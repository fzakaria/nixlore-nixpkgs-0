From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] qt6.qtModule: be more verbose everywhere else too
Date: Tue, 07 Oct 2025 17:12:39 +0000
Message-ID: <449572.patch.745d05cff5a8@nixpkgs.nixlore.dev>
In-Reply-To: <449572@nixpkgs.nixlore.dev>
References: <449572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449572/commits/745d05cff5a8e51c7fdeae39de24478aab093e3d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 23 +++++++++++---------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index ac37bfd4f96e..07aa27e13abf 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -37,18 +37,21 @@ stdenv.mkDerivation (
       (lib.warnIf (args ? qtInputs) "qt6.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
       ++ (args.propagatedBuildInputs or [ ]);
 
-    cmakeFlags =
+    cmakeFlags = [
+      # be more verbose
+      "--log-level=STATUS"
       # don't leak OS version into the final output
       # https://bugreports.qt.io/browse/QTBUG-136060
-      [ "-DCMAKE_SYSTEM_VERSION=" ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
-        # This is only used for the min version check, which we disabled above.
-        # When this variable is not set, cmake tries to execute xcodebuild
-        # to query the version.
-        "-DQT_INTERNAL_XCODE_VERSION=0.1"
-      ]
-      ++ args.cmakeFlags or [ ];
+      "-DCMAKE_SYSTEM_VERSION="
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
+      # This is only used for the min version check, which we disabled above.
+      # When this variable is not set, cmake tries to execute xcodebuild
+      # to query the version.
+      "-DQT_INTERNAL_XCODE_VERSION=0.1"
+    ]
+    ++ args.cmakeFlags or [ ];
 
     moveToDev = false;
 
