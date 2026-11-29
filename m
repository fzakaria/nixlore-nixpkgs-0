From: =?utf-8?q?Pawe=C5=82_Chwa=C5=82a?= <pawel.chwala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: write transcoding.deleteSegments to encoding.xml
Date: Sun, 29 Nov 2026 19:28:27 +0000
Message-ID: <595182.patch.35a90fe60b0c@nixpkgs.nixlore.dev>
In-Reply-To: <595182@nixpkgs.nixlore.dev>
References: <595182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595182/commits/35a90fe60b0c296b2d29ee04e127cbef1e781ebc
X-GitHub-Login: cepe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was declared but never written, so with forceEncodingConfig
segment deletion stayed off whatever it was set to. Jellyfin only reads a
stream-copy remux at 10 times the playback speed (-readrate 10) when
segment deletion is on; without it ffmpeg remuxes the whole file at once.

Co-authored-by: Claude <noreply@anthropic.com>
---
 nixos/modules/services/misc/jellyfin.nix | 1 +
 nixos/tests/jellyfin.nix                 | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..482cb2050090 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -53,6 +53,7 @@ let
         if cfg.transcoding.threadCount != null then toString cfg.transcoding.threadCount else "-1"
       }</EncodingThreadCount>
       <EnableThrottling>${boolToString cfg.transcoding.throttleTranscoding}</EnableThrottling>
+      <EnableSegmentDeletion>${boolToString cfg.transcoding.deleteSegments}</EnableSegmentDeletion>
       <EnableTonemapping>${boolToString cfg.transcoding.enableToneMapping}</EnableTonemapping>
       <EnableSubtitleExtraction>${boolToString cfg.transcoding.enableSubtitleExtraction}</EnableSubtitleExtraction>
       <H264Crf>${toString cfg.transcoding.h264Crf}</H264Crf>
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 3c89460ff18c..cbda03e5fcfd 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -120,6 +120,9 @@
           # Verify encoding.xml exists
           machineWithForceConfig.succeed("test -f /var/lib/jellyfin/config/encoding.xml")
 
+          # Verify transcoding.deleteSegments (default true) is written
+          machineWithForceConfig.succeed("grep -q '<EnableSegmentDeletion>true</EnableSegmentDeletion>' /var/lib/jellyfin/config/encoding.xml")
+
           # Stop service before modifying config
           machineWithForceConfig.succeed("systemctl stop jellyfin.service")
 
