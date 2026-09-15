From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cutechess: 1.4.0 -> 1.5.1
Date: Tue, 15 Sep 2026 06:42:54 +0000
Message-ID: <563462.patch.c9d1ac91f452@nixpkgs.nixlore.dev>
In-Reply-To: <563462@nixpkgs.nixlore.dev>
References: <563462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563462/commits/c9d1ac91f452b85f08f045862191658eaba13350
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package now uses `qt6` not `qt5`
removed `postInstall` as upstream's makefile itself installs
bin/lib/share outputs; see https://github.com/cutechess/cutechess/blob/v1.5.1/CMakeLists.txt#L316-L324
added `strictDeps`, `doCheck`, `versionCheckHook` and
`nix-update-script`
---
 pkgs/by-name/cu/cutechess/package.nix | 33 ++++++++++++++++-----------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cu/cutechess/package.nix b/pkgs/by-name/cu/cutechess/package.nix
index 01156db18db4..7c2fff8970c8 100644
--- a/pkgs/by-name/cu/cutechess/package.nix
+++ b/pkgs/by-name/cu/cutechess/package.nix
@@ -2,41 +2,48 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  pkg-config,
-  qt5,
+  qt6,
+  versionCheckHook,
+  nix-update-script,
   lib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutechess";
-  version = "1.4.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "cutechess";
     repo = "cutechess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vhS3Eenxcq7D8E5WVON5C5hCTytcEVbYUeuCkfB0apA=";
+    hash = "sha256-FbLYAvEb5g63T4Hp4MDY4uyZWdJdd46bOqC8c4GI7cw=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
-    pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
+
   buildInputs = [
-    qt5.qtbase
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qt5compat
   ];
 
-  postInstall = ''
-    install -Dm555 cutechess{,-cli} -t $out/bin/
-    install -Dm444 libcutechess.a -t $out/lib/
-    install -Dm444 $src/docs/cutechess-cli.6 -t $out/share/man/man6/
-    install -Dm444 $src/docs/cutechess-engines.json.5 -t $out/share/man/man5/
-  '';
+  doCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/cutechess-cli";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "GUI, CLI, and library for playing chess";
     homepage = "https://cutechess.com/";
+    changelog = "https://github.com/cutechess/cutechess/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = with lib.platforms; (linux ++ windows);
