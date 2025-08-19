From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] collada2gltf: drop
Date: Tue, 19 Aug 2025 14:37:08 +0000
Message-ID: <435019.patch.ecba8f422b91@nixpkgs.nixlore.dev>
In-Reply-To: <435019@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019/commits/ecba8f422b9139a20cde3271c105e21214ec7c52
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendors outdated dependencies that don’t build with supported
compilers. I tried my best to devendor, but I was unable to get it
building, and upstream has not been active in half a decade.
---
 pkgs/by-name/co/collada2gltf/package.nix | 39 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/co/collada2gltf/package.nix

diff --git a/pkgs/by-name/co/collada2gltf/package.nix b/pkgs/by-name/co/collada2gltf/package.nix
deleted file mode 100644
index c3c143419101..000000000000
--- a/pkgs/by-name/co/collada2gltf/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  fetchFromGitHub,
-  gcc10Stdenv,
-  lib,
-  cmake,
-}:
-gcc10Stdenv.mkDerivation rec {
-  pname = "COLLADA2GLTF";
-  version = "2.1.5";
-
-  src = fetchFromGitHub {
-    owner = "KhronosGroup";
-    repo = "COLLADA2GLTF";
-    tag = "v${version}";
-    hash = "sha256-3Eo1qS6S5vlc/d2WB4iDJTjUnwMUrx9+Ln6n8PYU5qA=";
-    fetchSubmodules = true;
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 COLLADA2GLTF-bin $out/bin/COLLADA2GLTF
-
-    runHook postInstall
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "Command-line tool to convert COLLADA (.dae) files to glTF";
-    homepage = "https://github.com/KhronosGroup/COLLADA2GLTF";
-    license = lib.licenses.bsd3;
-    mainProgram = "COLLADA2GLTF";
-    maintainers = with lib.maintainers; [ shaddydc ];
-    platforms = with lib.platforms; unix ++ windows;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aa804154bc1d..9ec8c8620339 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -626,6 +626,7 @@ mapAliases {
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   collada-dom = opencollada; # added 2024-02-21
+  collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Addd 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
   colorstorm = throw "'colorstorm' has been removed because it was unmaintained in nixpkgs and upstream was rewritten."; # Added 2025-06-15
