From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: fix build on darwin
Date: Mon, 04 Aug 2025 21:18:43 +0000
Message-ID: <431029.patch.bd853b70ffc0@nixpkgs.nixlore.dev>
In-Reply-To: <431029@nixpkgs.nixlore.dev>
References: <431029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431029/commits/bd853b70ffc083b67c314df50b3c0fa69aeb1f10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 816a2b4b183f..771261fa1c21 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -18,19 +18,21 @@ buildGoModule (finalAttrs: {
     hash = "sha256-SjrkQFSjJrPNynARE92uKA53hkstIUBSvQbqcYSsnaM=";
   };
 
+  # rename TestMain to prevent it from running, as it panics in the sandbox.
+  postPatch = ''
+    substituteInPlace internal/llm/provider/openai_test.go \
+      --replace-fail \
+        "func TestMain" \
+        "func DisabledTestMain"
+  '';
+
   vendorHash = "sha256-aI3MSaQYUOLJxBxwCoVg13HpxK46q6ZITrw1osx5tiE=";
 
   ldflags = [
     "-s"
-    "-w"
     "-X=github.com/charmbracelet/crush/internal/version.Version=${finalAttrs.version}"
   ];
 
-  # rename TestMain to prevent it from running, as it panics in the sandbox.
-  postPatch = ''
-    sed -i 's/func TestMain/func DisabledTestMain/' internal/llm/provider/openai_test.go
-  '';
-
   checkFlags =
     let
       # these tests fail in the sandbox
@@ -42,15 +44,20 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  doInstallCheck = true;
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   updateScript = nix-update-script { };
 
   meta = {
     description = "Glamourous AI coding agent for your favourite terminal";
     homepage = "https://github.com/charmbracelet/crush";
+    changelog = "https://github.com/charmbracelet/crush/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.fsl11Mit;
     maintainers = with lib.maintainers; [ x123 ];
     mainProgram = "crush";
