From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] fcitx5-chewing: migrate to by-name
Date: Sun, 19 Apr 2026 21:25:54 +0000
Message-ID: <511568.patch.331e0ac99969@nixpkgs.nixlore.dev>
In-Reply-To: <511568@nixpkgs.nixlore.dev>
References: <511568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511568/commits/331e0ac99969963e7a31927be86f7c911c71f82f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-chewing/package.nix    | 41 +++++++++++++++++++
 .../inputmethods/fcitx5/fcitx5-chewing.nix    | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-chewing/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-chewing.nix

diff --git a/pkgs/by-name/fc/fcitx5-chewing/package.nix b/pkgs/by-name/fc/fcitx5-chewing/package.nix
new file mode 100644
index 000000000000..74df970f72b6
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-chewing/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  fcitx5,
+  libchewing,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-chewing";
+  version = "5.1.11";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-zOaXQUIW9+kOae2hajtnKLNmtlhZLuFAb+nts9gmivQ=";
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
+    libchewing
+  ];
+
+  meta = {
+    description = "Chewing wrapper for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-chewing";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ xrelkd ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chewing.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chewing.nix
deleted file mode 100644
index 74df970f72b6..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chewing.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  gettext,
-  fcitx5,
-  libchewing,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-chewing";
-  version = "5.1.11";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-zOaXQUIW9+kOae2hajtnKLNmtlhZLuFAb+nts9gmivQ=";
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
-    libchewing
-  ];
-
-  meta = {
-    description = "Chewing wrapper for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-chewing";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ xrelkd ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d5fbd933c0f..e834e09177e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2260,8 +2260,6 @@ with pkgs;
 
   fcitx5-skk = qt6Packages.callPackage ../tools/inputmethods/fcitx5/fcitx5-skk.nix { };
 
-  fcitx5-chewing = callPackage ../tools/inputmethods/fcitx5/fcitx5-chewing.nix { };
-
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
   fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
