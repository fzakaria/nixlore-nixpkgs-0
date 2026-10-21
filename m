From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eureka-editor: modernize
Date: Wed, 21 Oct 2026 00:12:01 +0000
Message-ID: <576606.patch.f1dc20c1a8bd@nixpkgs.nixlore.dev>
In-Reply-To: <576606@nixpkgs.nixlore.dev>
References: <576606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576606/commits/f1dc20c1a8bd1895bb491d793cda10a54732a108
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eureka-editor/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index f987d8b5c336..28bc757fc855 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -11,6 +11,8 @@
   libpng,
   libx11,
   libxpm,
+  nix-update-script,
+  versionCheckHook,
   wrapGAppsHook3,
   xdg-utils,
   zlib,
@@ -20,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "eureka-editor";
   version = "2.1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "ioan-chera";
     repo = "eureka-editor";
@@ -47,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "BIN_DIR" "bin")
+    (lib.cmakeBool "FLTK_SKIP_FLUID" true)
     (lib.cmakeBool "ENABLE_UNIT_TESTS" false)
     (lib.cmakeBool "USE_SYSTEM_FLTK" true)
   ];
@@ -61,16 +67,28 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 ../misc/eureka.6 -t $out/share/man/man6
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   preFixup = ''
     gappsWrapperArgs+=(--add-flags "--install $out/share/eureka")
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "eureka-(.*)"
+    ];
+  };
+
   meta = {
-    homepage = "https://eureka-editor.sourceforge.net";
     description = "Map editor for the classic DOOM games, and a few related games such as Heretic and Hexen";
-    mainProgram = "eureka";
+    homepage = "https://eureka-editor.sourceforge.net";
+    changelog = "https://github.com/ioan-chera/eureka-editor/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.all;
     badPlatforms = lib.platforms.darwin;
+    mainProgram = "eureka";
   };
 })
