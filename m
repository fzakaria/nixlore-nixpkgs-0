From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/61] qt5.*: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:31 +0000
Message-ID: <447364.patch.f6b75da2d534@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/f6b75da2d534b87464c25b5572c44fadb3231495
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 7 -------
 pkgs/development/libraries/qt-5/qtModule.nix       | 8 +-------
 2 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 57f77518ed55..4974937053ca 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -17,7 +17,6 @@
   python3,
   which,
   # darwin support
-  apple-sdk_14,
   xcbuild,
 
   dbus,
@@ -86,11 +85,6 @@ let
       "linux-generic-g++"
     else
       throw "Please add a qtPlatformCross entry for ${plat.config}";
-
-  # Per https://doc.qt.io/qt-5/macos.html#supported-versions: build SDK = 13.x or 14.x.
-  darwinVersionInputs = [
-    apple-sdk_14
-  ];
 in
 
 stdenv.mkDerivation (
@@ -153,7 +147,6 @@ stdenv.mkDerivation (
       ++ lib.optionals (!stdenv.hostPlatform.isDarwin) (
         lib.optional withLibinput libinput ++ lib.optional withGtk3 gtk3
       )
-      ++ lib.optional stdenv.hostPlatform.isDarwin darwinVersionInputs
       ++ lib.optional developerBuild gdb
       ++ lib.optional (cups != null) cups
       ++ lib.optional mysqlSupport libmysqlclient
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 165b4271c077..fa21bb05c864 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   mkDerivation,
-  apple-sdk_14,
   perl,
   qmake,
   patches,
@@ -29,12 +28,7 @@ mkDerivation (
     inherit pname version src;
     patches = (args.patches or [ ]) ++ (patches.${pname} or [ ]);
 
-    buildInputs =
-      args.buildInputs or [ ]
-      # Per https://doc.qt.io/qt-5/macos.html#supported-versions
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        apple-sdk_14
-      ];
+    buildInputs = args.buildInputs or [ ];
 
     nativeBuildInputs =
       (args.nativeBuildInputs or [ ])
