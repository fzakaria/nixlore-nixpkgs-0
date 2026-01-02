From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zynaddsubfx: remove lash
Date: Fri, 02 Jan 2026 12:51:20 +0000
Message-ID: <476232.patch.1851207d133d@nixpkgs.nixlore.dev>
In-Reply-To: <476232@nixpkgs.nixlore.dev>
References: <476232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476232/commits/1851207d133d3f7ce00ac27407cce3dac39678d8
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lash has not been maintained upstream since 2009, and it doesn't build
with GCC 15
---
 pkgs/applications/audio/zynaddsubfx/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
index c153d899aa27..ea7cbdfe621c 100644
--- a/pkgs/applications/audio/zynaddsubfx/default.nix
+++ b/pkgs/applications/audio/zynaddsubfx/default.nix
@@ -24,8 +24,6 @@
   ladspaH,
   jackSupport ? true,
   libjack2,
-  lashSupport ? false,
-  lash,
   ossSupport ? true,
   portaudioSupport ? true,
   portaudio,
@@ -113,7 +111,6 @@ stdenv.mkDerivation rec {
     ladspaH
   ]
   ++ lib.optionals jackSupport [ libjack2 ]
-  ++ lib.optionals lashSupport [ lash ]
   ++ lib.optionals portaudioSupport [ portaudio ]
   ++ lib.optionals sndioSupport [ sndio ]
   ++ lib.optionals (guiModule == "fltk") [
