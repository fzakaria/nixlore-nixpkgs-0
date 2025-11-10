From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: update apple-sdk to 14 to fix eval
Date: Mon, 10 Nov 2025 10:48:14 +0000
Message-ID: <460315.patch.1aaea419cd3c@nixpkgs.nixlore.dev>
In-Reply-To: <460315@nixpkgs.nixlore.dev>
References: <460315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460315/commits/1aaea419cd3c730d19fbeacd26fc21805a17aa3d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcv-rack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index 337995abe01e..692c88ab0e3a 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -1,6 +1,6 @@
 {
   alsa-lib,
-  apple-sdk_13,
+  apple-sdk_14,
   cmake,
   copyDesktopItems,
   curl,
@@ -123,7 +123,7 @@ let
       libjack2
       libpulseaudio
     ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin [ apple-sdk_13 ];
+    ++ lib.optional stdenv.hostPlatform.isDarwin [ apple-sdk_14 ];
 
     cmakeFlags = [
       (lib.cmakeBool "RTAUDIO_API_ALSA" stdenv.hostPlatform.isLinux)
@@ -277,7 +277,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     zenity
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_13 ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_14 ];
 
   enableParallelBuilding = true;
 
