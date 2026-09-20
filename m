From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] svn-all-fast-export: move to by-name
Date: Sun, 20 Sep 2026 18:10:49 +0000
Message-ID: <565300.patch.f0ae2103d96c@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/f0ae2103d96c93fa15a7179212289f54521e8529
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../svn-all-fast-export/default.nix           | 56 -------------------
 .../sv/svn-all-fast-export/package.nix        | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/version-management/svn-all-fast-export/default.nix
 create mode 100644 pkgs/by-name/sv/svn-all-fast-export/package.nix

diff --git a/pkgs/applications/version-management/svn-all-fast-export/default.nix b/pkgs/applications/version-management/svn-all-fast-export/default.nix
deleted file mode 100644
index f1ee54731663..000000000000
--- a/pkgs/applications/version-management/svn-all-fast-export/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qt6,
-  subversion,
-  apr,
-}:
-
-let
-  version = "1.0.20";
-in
-stdenv.mkDerivation {
-  pname = "svn-all-fast-export";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "svn-all-fast-export";
-    repo = "svn2git";
-    rev = version;
-    sha256 = "sha256-ALZ9wGEM2woELUdCxG1SSzIhOCHERsnrSnCVN2MH9Lo=";
-  };
-
-  nativeBuildInputs = [
-    qt6.qmake
-    qt6.qttools
-  ];
-  buildInputs = [
-    apr.dev
-    subversion.dev
-    qt6.qtbase
-    qt6.qt5compat
-  ];
-
-  qmakeFlags = [
-    "VERSION=${version}"
-    "APR_INCLUDE=${apr.dev}/include/apr-1"
-    "SVN_INCLUDE=${subversion.dev}/include/subversion-1"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "CONFIG-=app_bundle"
-  ];
-
-  env.NIX_LDFLAGS = "-lsvn_fs-1";
-
-  dontWrapQtApps = true;
-
-  meta = {
-    homepage = "https://github.com/svn-all-fast-export/svn2git";
-    description = "Fast-import based converter for an svn repo to git repos";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.flokli ];
-    mainProgram = "svn-all-fast-export";
-  };
-}
diff --git a/pkgs/by-name/sv/svn-all-fast-export/package.nix b/pkgs/by-name/sv/svn-all-fast-export/package.nix
new file mode 100644
index 000000000000..f1ee54731663
--- /dev/null
+++ b/pkgs/by-name/sv/svn-all-fast-export/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  subversion,
+  apr,
+}:
+
+let
+  version = "1.0.20";
+in
+stdenv.mkDerivation {
+  pname = "svn-all-fast-export";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "svn-all-fast-export";
+    repo = "svn2git";
+    rev = version;
+    sha256 = "sha256-ALZ9wGEM2woELUdCxG1SSzIhOCHERsnrSnCVN2MH9Lo=";
+  };
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.qttools
+  ];
+  buildInputs = [
+    apr.dev
+    subversion.dev
+    qt6.qtbase
+    qt6.qt5compat
+  ];
+
+  qmakeFlags = [
+    "VERSION=${version}"
+    "APR_INCLUDE=${apr.dev}/include/apr-1"
+    "SVN_INCLUDE=${subversion.dev}/include/subversion-1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "CONFIG-=app_bundle"
+  ];
+
+  env.NIX_LDFLAGS = "-lsvn_fs-1";
+
+  dontWrapQtApps = true;
+
+  meta = {
+    homepage = "https://github.com/svn-all-fast-export/svn2git";
+    description = "Fast-import based converter for an svn repo to git repos";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.flokli ];
+    mainProgram = "svn-all-fast-export";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7345513949a4..94572508704c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1112,8 +1112,6 @@ with pkgs;
 
   gitRepo = git-repo;
 
-  svn-all-fast-export = callPackage ../applications/version-management/svn-all-fast-export { };
-
   inherit (haskellPackages) git-annex;
 
   inherit (haskellPackages) git-brunch;
