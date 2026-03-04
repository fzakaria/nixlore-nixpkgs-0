From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] qt5.qtwebkit: use lib.optionals for consistency and better readability
Date: Wed, 04 Mar 2026 16:43:25 +0000
Message-ID: <496613.patch.fc47535731bf@nixpkgs.nixlore.dev>
In-Reply-To: <496613@nixpkgs.nixlore.dev>
References: <496613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496613/commits/fc47535731bf138762257f043bda1b894c6eb6b1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/modules/qtwebkit.nix        | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index bf4282fffef0..775d0aa78156 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -51,7 +51,9 @@ qtModule {
     qtsensors
     qtwebchannel
   ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin qtmultimedia;
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    qtmultimedia
+  ];
   buildInputs = [
     fontconfig
     libwebp
@@ -90,12 +92,16 @@ qtModule {
       "-Wno-expansion-to-defined"
     ]
     # with gcc8, -Wclass-memaccess became part of -Wall and this too exceeds the logging limit
-    ++ lib.optional stdenv.cc.isGNU "-Wno-class-memaccess"
+    ++ lib.optionals stdenv.cc.isGNU [
+      "-Wno-class-memaccess"
+    ]
     # with clang this warning blows the log over Hydra's limit
-    ++ lib.optional stdenv.hostPlatform.isDarwin "-Wno-inconsistent-missing-override"
-    ++ lib.optional (
-      !stdenv.hostPlatform.isDarwin
-    ) ''-DNIXPKGS_LIBUDEV="${lib.getLib systemd}/lib/libudev"''
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-inconsistent-missing-override"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      ''-DNIXPKGS_LIBUDEV="${lib.getLib systemd}/lib/libudev"''
+    ]
   );
 
   doCheck = false; # fails 13 out of 13 tests (ctest)
