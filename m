From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/61] livkit-webrtc: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:21 +0000
Message-ID: <447364.patch.5f5b7dc7d2ec@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/5f5b7dc7d2ec2eb9c4c4e0c9d1f6a1fc0d0ed5bf
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-libwebrtc/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
index fe5235d5b492..89fbc8ec6f11 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/package.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/package.nix
@@ -9,7 +9,6 @@
   xcbuild,
   python3,
   ninja,
-  apple-sdk_14,
   darwinMinVersionHook,
   git,
   cpio,
@@ -191,11 +190,7 @@ stdenv.mkDerivation {
     glib
     alsa-lib
     pulseaudio
-  ])
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_14
-    (darwinMinVersionHook "12.3")
-  ];
+  ]);
 
   preConfigure = ''
     echo "generate_location_tags = true" >> build/config/gclient_args.gni
@@ -234,7 +229,7 @@ stdenv.mkDerivation {
     "is_clang=false"
   ])
   ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    ''mac_deployment_target="12.3"''
+    ''mac_deployment_target="${stdenv.hostPlatform.darwinMinVersion}"''
     "rtc_enable_symbol_export=true"
     "rtc_enable_objc_symbol_export=true"
     "rtc_include_dav1d_in_internal_decoder_factory=true"
