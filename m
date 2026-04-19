From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] fcitx5-table-other: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:43 +0000
Message-ID: <511403.patch.d8e7b1d0d865@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/d8e7b1d0d8650710961ca1f78a06e7c43818df41
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fc/fcitx5-table-other/package.nix | 43 +++++++++++++++++++
 .../fcitx5/fcitx5-table-other.nix             | 43 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-table-other/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix

diff --git a/pkgs/by-name/fc/fcitx5-table-other/package.nix b/pkgs/by-name/fc/fcitx5-table-other/package.nix
new file mode 100644
index 000000000000..f62e1611bcbb
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-table-other/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  libime,
+  boost,
+  fcitx5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-table-other";
+  version = "5.1.6";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-hqFui1Ycxih7I7VjUjfJe6V5I9RyamyNi6aZKcWGrWU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gettext
+    libime
+    fcitx5
+  ];
+
+  buildInputs = [
+    boost
+  ];
+
+  meta = {
+    description = "Some other tables for Fcitx";
+    homepage = "https://github.com/fcitx/fcitx5-table-other";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix
deleted file mode 100644
index f62e1611bcbb..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  gettext,
-  libime,
-  boost,
-  fcitx5,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-table-other";
-  version = "5.1.6";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-hqFui1Ycxih7I7VjUjfJe6V5I9RyamyNi6aZKcWGrWU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gettext
-    libime
-    fcitx5
-  ];
-
-  buildInputs = [
-    boost
-  ];
-
-  meta = {
-    description = "Some other tables for Fcitx";
-    homepage = "https://github.com/fcitx/fcitx5-table-other";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d9ffaef1d69..db5764692a52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
-
   flannel = callPackage ../tools/networking/flannel { };
   cni-plugin-flannel = callPackage ../tools/networking/flannel/plugin.nix { };
 
