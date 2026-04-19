From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] fcitx5-lua: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:37 +0000
Message-ID: <511403.patch.2572c13b4cbd@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/2572c13b4cbdff7ebe1031a6054daefe946a4592
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lua/package.nix        | 48 +++++++++++++++++++
 pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix | 44 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-lua/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix

diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
new file mode 100644
index 000000000000..17f7e97a0375
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-lua/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  fcitx5,
+  lua5_3,
+  gettext,
+}:
+
+let
+  lua = lua5_3;
+in
+stdenv.mkDerivation rec {
+  pname = "fcitx5-lua";
+  version = "5.0.16";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-df0BjORGT+zx/8kg/nGPDa9MBAXpPtdfx8S5O+E31wE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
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
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
deleted file mode 100644
index 4c37576ecc04..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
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
-    extra-cmake-modules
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
index ee4ff4238263..03d0e70e1789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
-
   fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
 
   fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix { };
