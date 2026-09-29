From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg: yet another instance of a test being included when it shouldn't be
Date: Tue, 29 Sep 2026 03:50:26 +0000
Message-ID: <568106.patch.a08efb22e720@nixpkgs.nixlore.dev>
In-Reply-To: <568106@nixpkgs.nixlore.dev>
References: <568106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568106/commits/a08efb22e720bcee7b1e2eac8b21ba5ca8546119
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1ad658baaf6e5871a3340a580caf470a25f52f7)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index f4b9eb7a1428..913aacb03fe1 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -467,8 +467,9 @@ stdenv.mkDerivation (
       substituteInPlace tools/Makefile \
         --replace-fail \
           'TOOLS = enc_recon_frame_test enum_options qt-faststart scale_slice_test trasher uncoded_frame' \
-          'TOOLS = enum_options qt-faststart trasher uncoded_frame
-      TOOLS-$(CONFIG_SWSCALE) += enc_recon_frame_test scale_slice_test'
+          'TOOLS = enum_options qt-faststart trasher
+      TOOLS-$(CONFIG_SWSCALE) += enc_recon_frame_test scale_slice_test
+      TOOLS-$(CONFIG_AVDEVICE:yes=$(CONFIG_AVFILTER)) += uncoded_frame'
     '';
 
     patches =
