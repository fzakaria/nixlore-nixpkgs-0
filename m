From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] nixos-icons: move to by-name
Date: Thu, 21 Aug 2025 08:34:17 +0000
Message-ID: <435514.patch.047dd7b524da@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/047dd7b524da8dd2da3da887a4d6b50829a11cc8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-icons/package.nix | 40 +++++++++++++++++++++++++
 pkgs/data/misc/nixos-artwork/icons.nix  | 40 -------------------------
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-icons/package.nix
 delete mode 100644 pkgs/data/misc/nixos-artwork/icons.nix

diff --git a/pkgs/by-name/ni/nixos-icons/package.nix b/pkgs/by-name/ni/nixos-icons/package.nix
new file mode 100644
index 000000000000..8a9ed3d40a84
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-icons/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  imagemagick,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixos-icons";
+  version = "0-unstable-2024-04-10";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "nixos-artwork";
+    rev = "f84c13adae08e860a7c3f76ab3a9bef916d276cc";
+    hash = "sha256-lO/2dLGK2f9pzLHudRIs4PUcGUliy7kfyt9r4CbhbVg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/icons";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    imagemagick
+  ];
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Icons of the Nix logo, in Freedesktop Icon Directory Layout";
+    homepage = "https://github.com/NixOS/nixos-artwork";
+    license = licenses.cc-by-40;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/data/misc/nixos-artwork/icons.nix b/pkgs/data/misc/nixos-artwork/icons.nix
deleted file mode 100644
index 8a9ed3d40a84..000000000000
--- a/pkgs/data/misc/nixos-artwork/icons.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  imagemagick,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nixos-icons";
-  version = "0-unstable-2024-04-10";
-
-  src = fetchFromGitHub {
-    owner = "NixOS";
-    repo = "nixos-artwork";
-    rev = "f84c13adae08e860a7c3f76ab3a9bef916d276cc";
-    hash = "sha256-lO/2dLGK2f9pzLHudRIs4PUcGUliy7kfyt9r4CbhbVg=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/icons";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    imagemagick
-  ];
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Icons of the Nix logo, in Freedesktop Icon Directory Layout";
-    homepage = "https://github.com/NixOS/nixos-artwork";
-    license = licenses.cc-by-40;
-    maintainers = [ ];
-    platforms = platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e4df9fee27b..9c446bee8cce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15633,7 +15633,6 @@ with pkgs;
   nixpkgs-manual = callPackage ../../doc/doc-support/package.nix { };
 
   nixos-artwork = callPackage ../data/misc/nixos-artwork { };
-  nixos-icons = callPackage ../data/misc/nixos-artwork/icons.nix { };
 
   nixos-rebuild = callPackage ../os-specific/linux/nixos-rebuild { };
 
