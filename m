From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] leanPackages.lean4export: init at 4.35.0
Date: Fri, 27 Nov 2026 10:24:51 +0000
Message-ID: <594052.patch.9fe7348d7447@nixpkgs.nixlore.dev>
In-Reply-To: <594052@nixpkgs.nixlore.dev>
References: <594052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594052/commits/9fe7348d7447772a6cfb9d9a4fd58a9f1ddcbaae
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lean-modules/lean4export/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/lean-packages.nix              |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/lean-modules/lean4export/default.nix

diff --git a/pkgs/development/lean-modules/lean4export/default.nix b/pkgs/development/lean-modules/lean4export/default.nix
new file mode 100644
index 000000000000..6f1d18180abf
--- /dev/null
+++ b/pkgs/development/lean-modules/lean4export/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildLakePackage,
+}:
+
+buildLakePackage (finalAttrs: {
+  version = "4.35.0";
+  pname = "lean4export";
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "lean4export";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LysjGOikBaaOdZdwxA+RwzfnQweTaU3kpFuWc6LxmXc=";
+  };
+
+  # force Export.Parse target for lean4lean
+  buildTargets = [
+    "lean4export"
+    "Export.Parse:c.o.export"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    lake test
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Plain-text declaration export for Lean 4";
+    homepage = "https://github.com/leanprover/lean4export";
+    license = licenses.asl20;
+    mainProgram = "lean4export";
+    maintainers = with maintainers; [ stephen-huan ];
+  };
+})
diff --git a/pkgs/top-level/lean-packages.nix b/pkgs/top-level/lean-packages.nix
index e52697bf149b..9632194f38b3 100644
--- a/pkgs/top-level/lean-packages.nix
+++ b/pkgs/top-level/lean-packages.nix
@@ -17,6 +17,7 @@ lib.makeScope newScope (self: {
   Qq = self.callPackage ../development/lean-modules/Qq { };
   proofwidgets = self.callPackage ../development/lean-modules/proofwidgets { };
   plausible = self.callPackage ../development/lean-modules/plausible { };
+  lean4export = self.callPackage ../development/lean-modules/lean4export { };
   LeanSearchClient = self.callPackage ../development/lean-modules/LeanSearchClient { };
   Cli = self.callPackage ../development/lean-modules/Cli { };
   importGraph = self.callPackage ../development/lean-modules/importGraph { };
