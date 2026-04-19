From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fcitx5-hangul: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:57 +0000
Message-ID: <511568.patch.55e16f76de83@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/55e16f76de839c82386a8c46f4b4c09f3c2b8ff9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-hangul/package.nix     | 46 +++++++++++++++++++
 .../inputmethods/fcitx5/fcitx5-hangul.nix     | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-hangul/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix

diff --git a/pkgs/by-name/fc/fcitx5-hangul/package.nix b/pkgs/by-name/fc/fcitx5-hangul/package.nix
new file mode 100644
index 000000000000..72b8dd1eed4a
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-hangul/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  fcitx5,
+  libhangul,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-hangul";
+  version = "5.1.9";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-zxq/nINxLvhZCcndNyAUAOY74npFXcYUR78TlZVyRUk=";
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
+    libhangul
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) fcitx5;
+  };
+
+  meta = {
+    description = "Hangul wrapper for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-hangul";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ xrelkd ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix
deleted file mode 100644
index 72b8dd1eed4a..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-hangul.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  gettext,
-  fcitx5,
-  libhangul,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-hangul";
-  version = "5.1.9";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-zxq/nINxLvhZCcndNyAUAOY74npFXcYUR78TlZVyRUk=";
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
-    libhangul
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) fcitx5;
-  };
-
-  meta = {
-    description = "Hangul wrapper for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-hangul";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ xrelkd ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c7902b037be..a1c3484588c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2262,8 +2262,6 @@ with pkgs;
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
-  fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
-
   fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
 
   fcitx5-table-extra = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-extra.nix { };
