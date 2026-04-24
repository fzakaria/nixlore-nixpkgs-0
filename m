From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfstoneextract: change source, modernize
Date: Fri, 24 Apr 2026 23:09:10 +0000
Message-ID: <513221.patch.969f9ae9f53e@nixpkgs.nixlore.dev>
In-Reply-To: <513221@nixpkgs.nixlore.dev>
References: <513221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513221/commits/969f9ae9f53e29a1ebc758dd6c2c03f28cdbdb49
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfstoneextract/package.nix | 32 +++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wo/wolfstoneextract/package.nix b/pkgs/by-name/wo/wolfstoneextract/package.nix
index 4f779d08633d..4493b4b779c1 100644
--- a/pkgs/by-name/wo/wolfstoneextract/package.nix
+++ b/pkgs/by-name/wo/wolfstoneextract/package.nix
@@ -1,34 +1,44 @@
 {
   lib,
   stdenv,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   cmake,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wolfstoneextract";
   version = "1.2";
 
-  src = fetchFromBitbucket {
-    owner = "ecwolf";
-    repo = "wolfstoneextract";
-    rev = finalAttrs.version;
+  src = fetchFromGitHub {
+    owner = "ECWolfEngine";
+    repo = "WolfstoneExtract";
+    tag = finalAttrs.version;
     hash = "sha256-yrYLP2ewOtiry+EgH1IEaxz2Q55mqQ6mRGSxzVUnJ8Q=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--help" ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility to extract Wolfstone data from Wolfenstein II";
+    homepage = "https://github.com/ECWolfEngine/WolfstoneExtract";
+    changelog = "https://github.com/ECWolfEngine/WolfstoneExtract/blob/${finalAttrs.src.rev}/changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ keenanweaver ];
     mainProgram = "wolfstoneextract";
-    homepage = "https://bitbucket.org/ecwolf/wolfstoneextract/src/master/";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
     platforms = [ "x86_64-linux" ];
-    license = with lib.licenses; [
-      gpl3Only
-      bsd3
-    ];
-    maintainers = with lib.maintainers; [ keenanweaver ];
   };
 })
