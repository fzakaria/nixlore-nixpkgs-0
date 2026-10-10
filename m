From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rbdoom-3-bfg: modernize
Date: Sat, 10 Oct 2026 00:40:16 +0000
Message-ID: <572296.patch.a2d007c34ec4@nixpkgs.nixlore.dev>
In-Reply-To: <572296@nixpkgs.nixlore.dev>
References: <572296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572296/commits/a2d007c34ec4b0f1944f3ae89c3bffbdf845ddd8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbdoom-3-bfg/package.nix | 39 ++++++++++++++++--------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
index 54dce8157315..1e3f363de497 100644
--- a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
+++ b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
@@ -2,13 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  SDL2,
   cmake,
   directx-shader-compiler,
   ispc,
   ncurses,
+  nix-update-script,
   openal,
   rapidjson,
-  SDL2,
+  versionCheckHook,
   vulkan-headers,
   vulkan-loader,
   zlib,
@@ -18,9 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rbdoom-3-bfg";
   version = "1.6.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "RobertBeckebans";
-    repo = "rbdoom-3-bfg";
+    repo = "RBDOOM-3-BFG";
     tag = "v${finalAttrs.version}";
     hash = "sha256-9BZEFO+e5IG6hv9+QI9OJecQ84rLTWBDz4k0GU6SeDE=";
     fetchSubmodules = true;
@@ -48,33 +53,41 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeDir = "../neo";
+
   cmakeFlags = [
-    "-DFFMPEG=OFF"
-    "-DBINKDEC=ON"
-    "-DUSE_SYSTEM_RAPIDJSON=ON"
-    "-DUSE_SYSTEM_ZLIB=ON"
+    (lib.cmakeBool "FFMPEG" false)
+    (lib.cmakeBool "BINKDEC" true)
+    (lib.cmakeBool "USE_SYSTEM_RAPIDJSON" true)
+    (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
   ];
 
   buildFlags = [ "RBDoom3BFG" ];
 
-  # it caused build failure
-  hardeningDisable = [ "fortify3" ];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    install RBDoom3BFG $out/bin/RBDoom3BFG
+    install -Dm755 RBDoom3BFG -t $out/bin
 
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
-    homepage = "https://github.com/RobertBeckebans/RBDOOM-3-BFG";
     description = "Doom 3 BFG Edition with modern engine features";
-    mainProgram = "RBDoom3BFG";
+    homepage = "https://github.com/RobertBeckebans/RBDOOM-3-BFG";
+    changelog = "https://github.com/RobertBeckebans/RBDOOM-3-BFG/blob/${finalAttrs.src.tag}/RELEASE-NOTES.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ Zaechus ];
     platforms = lib.platforms.unix;
+    mainProgram = "RBDoom3BFG";
   };
 })
