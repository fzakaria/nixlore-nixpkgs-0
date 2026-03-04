From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qt5.qtwebengine: use lib.optionals for consistency and better readability
Date: Wed, 04 Mar 2026 16:43:24 +0000
Message-ID: <496613.patch.fa3f4ed2f513@nixpkgs.nixlore.dev>
In-Reply-To: <496613@nixpkgs.nixlore.dev>
References: <496613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496613/commits/fa3f4ed2f51363fff1f3bda5f5d9d6b2bfed9bd8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/modules/qtwebengine.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index cb42d9d3ce0e..51966dfaea00 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -330,10 +330,12 @@ qtModule (
       "--"
       "-system-ffmpeg"
     ]
-    ++ lib.optional (
-      pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform
-    ) "-webengine-webrtc-pipewire"
-    ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
+    ++ lib.optionals (pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform) [
+      "-webengine-webrtc-pipewire"
+    ]
+    ++ lib.optionals enableProprietaryCodecs [
+      "-proprietary-codecs"
+    ];
 
     propagatedBuildInputs = [
       qtdeclarative
@@ -402,7 +404,9 @@ qtModule (
 
     # FIXME These dependencies shouldn't be needed but can't find a way
     # around it. Chromium pulls this in while bootstrapping GN.
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cctools.libtool
+    ];
 
     buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
       cups
