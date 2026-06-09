From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lua: switch to finalAttrs, hardcode pname, move lua5_3 out of top-level
Date: Tue, 09 Jun 2026 14:22:26 +0000
Message-ID: <529962.patch.a552f494b9da@nixpkgs.nixlore.dev>
In-Reply-To: <529962@nixpkgs.nixlore.dev>
References: <529962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529962/commits/a552f494b9da0111983de9aa2185678e2bf223b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5

fcitx5-lua: migrate to by-name

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/fc/fcitx5-lua/package.nix        | 53 +++++++++++++++++++
 pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix | 46 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-lua/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix

diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
new file mode 100644
index 000000000000..9b3ffe06eff8
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-lua/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  kdePackages,
+  fcitx5,
+  lua5_3,
+  gettext,
+}:
+
+let
+  lua = lua5_3;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-lua";
+  version = "5.0.16";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = "fcitx5-lua";
+    tag = finalAttrs.version;
+    hash = "sha256-df0BjORGT+zx/8kg/nGPDa9MBAXpPtdfx8S5O+E31wE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.extra-cmake-modules
+    gettext
+  ];
+
+  buildInputs = [
+    fcitx5
+    lua
+  ];
+
+  passthru = {
+    extraLdLibraries = [ lua ];
+  };
+
+  meta = {
+    description = "Lua support for Fcitx 5";
+    homepage = "https://github.com/fcitx/fcitx5-lua";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
deleted file mode 100644
index 884d77a7005d..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  kdePackages,
-  fcitx5,
-  lua,
-  gettext,
-}:
-stdenv.mkDerivation rec {
-  pname = "fcitx5-lua";
-  version = "5.0.16";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-df0BjORGT+zx/8kg/nGPDa9MBAXpPtdfx8S5O+E31wE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    kdePackages.extra-cmake-modules
-    gettext
-  ];
-
-  buildInputs = [
-    fcitx5
-    lua
-  ];
-
-  passthru = {
-    extraLdLibraries = [ lua ];
-  };
-
-  meta = {
-    description = "Lua support for Fcitx 5";
-    homepage = "https://github.com/fcitx/fcitx5-lua";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30674f248999..de79450156a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2159,8 +2159,6 @@ with pkgs;
 
   Fabric = with python3Packages; toPythonApplication fabric;
 
-  fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
-
   flatpak-builder = callPackage ../development/tools/flatpak-builder {
     binutils = binutils-unwrapped;
   };
