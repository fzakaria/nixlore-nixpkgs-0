From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beads: fix build
Date: Mon, 21 Sep 2026 09:53:30 +0000
Message-ID: <565480.patch.5bd8a2e6975f@nixpkgs.nixlore.dev>
In-Reply-To: <565480@nixpkgs.nixlore.dev>
References: <565480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565480/commits/5bd8a2e6975f9a0e57320d84e7e5c1c2f15d1ca8
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beads/package.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
index 8e2fd11e58e0..05b606e354b6 100644
--- a/pkgs/by-name/be/beads/package.nix
+++ b/pkgs/by-name/be/beads/package.nix
@@ -63,12 +63,35 @@ buildGoModule (finalAttrs: {
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Checks for /etc/passwd which isn't available in sandbox
         "TestCleanupMergeArtifacts_CommandInjectionPrevention"
+        # Test-harness hygiene: reaps leaked `dolt sql-server` processes by
+        # shelling out to `ps`, whose exec the Darwin build sandbox denies, so
+        # the sweep finds nothing and the fake server outlives the assertion.
+        # Nothing outside _test.go calls the swept code; `bd` is unaffected.
+        "TestRunTestsAndSweepReapsOrphanedServer"
+        # Both pin a proxied-server root at a literal /tmp path, so the workspace
+        # gate they open lands in the host /tmp that Darwin builds share (it is
+        # a sandbox-path, unlike the private /tmp a Linux build gets). The 0600
+        # lock files outlive the build and belong to whichever _nixbld user ran
+        # it, so the next build under a different user is denied.
+        "TestMigrateToProxiedServer_AlreadyProxiedRejectsBadSidecar"
+        "TestMigrateToProxiedServer_AlreadyProxiedRefusalsAreTyped"
       ];
     in
-    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
+    [
+      # cmd/bd is a ~1500-test, largely serial suite: most cases spawn a bd
+      # subprocess backed by an embedded Dolt instance, so Go's 10m default
+      # deadline expires mid-run and panics without naming a failing test.
+      # 25m matches upstream's own per-package deadline in scripts/test.sh.
+      "-timeout=25m"
+      "-skip=^(${lib.concatStringsSep "|" skippedTests})$"
+    ];
 
   preCheck = ''
-    export PATH="$out/bin:$PATH"
+    # Subprocess tests build their own bd binary (~45s each) unless pointed at
+    # a prebuilt one. $out is not populated until installPhase, so hand them
+    # the binary buildPhase just produced.
+    export BEADS_TEST_BD_BINARY="$GOPATH/bin/bd"
+    export PATH="$GOPATH/bin:$PATH"
   '';
 
   postInstall = ''
