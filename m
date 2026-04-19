From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] fcitx5-chewing: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:36 +0000
Message-ID: <511403.patch.16d64d26291e@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/16d64d26291e8b140f80eb53e7ef3f466a26b4ba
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
index aa5b640b7dab..ee4ff4238263 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-chewing = callPackage ../tools/inputmethods/fcitx5/fcitx5-chewing.nix { };
-
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
   fcitx5-m17n = callPackage ../tools/inputmethods/fcitx5/fcitx5-m17n.nix { };
