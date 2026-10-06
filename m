From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qt6.qtpim: init at 6.12.0-beta1-unstable-2026-07-06
Date: Tue, 06 Oct 2026 17:48:00 +0000
Message-ID: <570955.patch.de59057f71f5@nixpkgs.nixlore.dev>
In-Reply-To: <570955@nixpkgs.nixlore.dev>
References: <570955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570955/commits/de59057f71f54ca24ba6ae2ad4b4198a09fb5d08
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think they plan on adding this to their release cycle, so it'll be fetched from GitHub & bolted-on like in our Qt5 scope.
---
 pkgs/development/libraries/qt-6/default.nix   | 15 ++++++++++++++
 .../libraries/qt-6/modules/qtpim.nix          | 20 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtpim.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6f1489005a12..be1f1b32e37b 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -6,6 +6,7 @@
   generateSplicesForMkScope,
   makeScopeWithSplicing',
   fetchurl,
+  fetchFromGitHub,
   fetchpatch2,
   makeSetupHook,
   makeWrapper,
@@ -24,6 +25,19 @@ let
   srcs = import ./srcs.nix {
     inherit fetchurl;
     mirror = "mirror://qt";
+  }
+  // {
+    # qtpim has no official releases
+    qtpim = rec {
+      version = "6.12.0-beta1-unstable-2026-07-06";
+      src = fetchFromGitHub {
+        owner = "qt";
+        repo = "qtpim";
+        rev = "d03b5f636cd109848eacd8742f972b141805f365";
+        hash = "sha256-AekhLGv8IOaC4cB1sVmorwiEkj1+fBPpQEMu17S3mNo=";
+        name = "qtpim-src-${version}";
+      };
+    };
   };
 
   addPackages =
@@ -93,6 +107,7 @@ let
       };
       qtmqtt = callPackage ./modules/qtmqtt.nix { };
       qtnetworkauth = callPackage ./modules/qtnetworkauth.nix { };
+      qtpim = callPackage ./modules/qtpim.nix { };
       qtpositioning = callPackage ./modules/qtpositioning.nix { };
       qtsensors = callPackage ./modules/qtsensors.nix { };
       qtserialbus = callPackage ./modules/qtserialbus.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtpim.nix b/pkgs/development/libraries/qt-6/modules/qtpim.nix
new file mode 100644
index 000000000000..0eec9f69e108
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtpim.nix
@@ -0,0 +1,20 @@
+{
+  qtModule,
+  lib,
+  qtbase,
+  qtdeclarative,
+}:
+
+qtModule {
+  pname = "qtpim";
+
+  propagatedBuildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+
+  cmakeFlags = [
+    # Does not take part in the release cycles
+    (lib.cmakeBool "QT_NO_PACKAGE_VERSION_CHECK" true)
+  ];
+}
