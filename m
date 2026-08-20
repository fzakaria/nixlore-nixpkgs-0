From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbs: 1.24.1 -> 3.3.1
Date: Thu, 20 Aug 2026 06:14:08 +0000
Message-ID: <554606.patch.caa7fa5e09b7@nixpkgs.nixlore.dev>
In-Reply-To: <554606@nixpkgs.nixlore.dev>
References: <554606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554606/commits/caa7fa5e09b74d9bbf34c092eccbb6cca96fd027
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbs/package.nix | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qb/qbs/package.nix b/pkgs/by-name/qb/qbs/package.nix
index 761cdb8a2162..5151f71603e5 100644
--- a/pkgs/by-name/qb/qbs/package.nix
+++ b/pkgs/by-name/qb/qbs/package.nix
@@ -1,41 +1,38 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  libsForQt5,
+  fetchgit,
+  cmake,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
   pname = "qbs";
 
-  version = "1.24.1";
+  version = "3.3.1";
 
-  src = fetchFromGitHub {
-    owner = "qbs";
-    repo = "qbs";
-    rev = "v${version}";
-    sha256 = "sha256-nL7UZh29Oecu3RvXYg5xsin2IvPWpApleLH37sEdSAI=";
+  src = fetchgit {
+    url = "https://code.qt.io/qbs/qbs.git";
+    tag = "v${version}";
+    sha256 = "sha256-1W7+CZt1mtx8RdcZxhEhgi6+4/SPQAjic8yYXckBuJg=";
   };
 
-  nativeBuildInputs = [ libsForQt5.qmake ];
-
   dontWrapQtApps = true;
 
-  qmakeFlags = [
-    "QBS_INSTALL_PREFIX=$(out)"
-    "qbs.pro"
-  ];
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtscript
+    qt6.qtbase
+    qt6.qt5compat
   ];
 
   meta = {
     description = "Tool that helps simplify the build process for developing projects across multiple platforms";
     homepage = "https://wiki.qt.io/Qbs";
     license = lib.licenses.lgpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      robinheghan
+    ];
+    platforms = lib.platforms.unix;
   };
 }
