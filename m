From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] qt6Packages.qgpgme: build from new repo
Date: Tue, 14 Oct 2025 08:16:57 +0000
Message-ID: <451898.patch.feae9a142c99@nixpkgs.nixlore.dev>
In-Reply-To: <451898@nixpkgs.nixlore.dev>
References: <451898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451898/commits/feae9a142c999339804055fa558c7c3b8e30d4d9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qgpgme/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  2 +-
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/qgpgme/default.nix

diff --git a/pkgs/development/libraries/qgpgme/default.nix b/pkgs/development/libraries/qgpgme/default.nix
new file mode 100644
index 000000000000..e8644c8ccb9e
--- /dev/null
+++ b/pkgs/development/libraries/qgpgme/default.nix
@@ -0,0 +1,43 @@
+{
+  cmake,
+  fetchurl,
+  gpgme,
+  gpgmepp,
+  lib,
+  libgpg-error,
+  qtbase,
+  stdenv,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qgpgme";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "mirror://gnupg/qgpgme/qgpgme-${finalAttrs.version}.tar.xz";
+    hash = "sha256-FWRbJHXMphGOsu0zGzqNlELJ1AGcOEa6P20lMhtKYa0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    gpgme
+    gpgmepp
+    libgpg-error
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    changelog = "https://dev.gnupg.org/source/gpgmeqt/browse/master/NEWS;gpgmeqt-${finalAttrs.version}?as=remarkup";
+    description = "Qt API bindings/wrapper for GPGME";
+    homepage = "https://dev.gnupg.org/source/gpgmeqt/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 6aae3abf5efd..a2b08c9031b9 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -87,7 +87,7 @@ makeScopeWithSplicing' {
       };
       qcoro = callPackage ../development/libraries/qcoro { };
       qcustomplot = callPackage ../development/libraries/qcustomplot { };
-      qgpgme = callPackage ../development/libraries/gpgme { };
+      qgpgme = callPackage ../development/libraries/qgpgme { };
       qhotkey = callPackage ../development/libraries/qhotkey { };
       qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
       packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
