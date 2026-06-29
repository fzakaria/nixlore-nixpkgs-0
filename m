From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kitops: enable tests
Date: Mon, 29 Jun 2026 23:23:19 +0000
Message-ID: <536838.patch.d7524656d6ff@nixpkgs.nixlore.dev>
In-Reply-To: <536838@nixpkgs.nixlore.dev>
References: <536838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536838/commits/d7524656d6ff8c58878c8549f943b3b9256a59b3
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitops/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
index bb32cd1d4966..b278e420f683 100644
--- a/pkgs/by-name/ki/kitops/package.nix
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -30,8 +30,28 @@ buildGoModule (finalAttrs: {
     mv $out/bin/kitops $out/bin/kit
   '';
 
-  # The testing/ integration suite requires network access.
-  doCheck = false;
+  # These tests start the `kit dev` server or otherwise exercise code paths
+  # that contact a registry, which requires network access unavailable in
+  # the build sandbox.
+  checkFlags =
+    let
+      skippedTests = [
+        "TestDevCommand"
+        "TestDevDirectory"
+        "TestDevReferenceExtraction"
+        "TestListFormatVariants"
+      ];
+    in
+    [ "-skip=^(${builtins.concatStringsSep "|" skippedTests})$" ];
+
+  # `subPackages` limits the default `getGoDirs` to the root package, which has
+  # no tests, so run the whole module's test suite explicitly.
+  checkPhase = ''
+    runHook preCheck
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    go test ./... "$checkFlags"
+    runHook postCheck
+  '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
