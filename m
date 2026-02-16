From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: add options for downmixing audio to stereo
Date: Mon, 16 Feb 2026 20:54:55 +0000
Message-ID: <491156.patch.59040b89c69c@nixpkgs.nixlore.dev>
In-Reply-To: <491156@nixpkgs.nixlore.dev>
References: <491156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491156/commits/59040b89c69ca618da4d425ebe419574f2c4a0c1
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds more options in the transcoding category for downmixing
transcoded audio to stereo.
---
 nixos/modules/services/misc/jellyfin.nix | 32 ++++++++++++++++++++++++
 nixos/tests/jellyfin.nix                 |  6 +++++
 2 files changed, 38 insertions(+)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 5c08fc478e45..5e8bd09371b3 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -27,6 +27,7 @@ let
     enum
     ints
     nullOr
+    number
     path
     str
     submodule
@@ -58,6 +59,8 @@ let
       <AllowAv1Encoding>${boolToString cfg.transcoding.hardwareEncodingCodecs.av1}</AllowAv1Encoding>
       <EnableIntelLowPowerH264HwEncoder>${boolToString cfg.transcoding.enableIntelLowPowerEncoding}</EnableIntelLowPowerH264HwEncoder>
       <EnableIntelLowPowerHevcHwEncoder>${boolToString cfg.transcoding.enableIntelLowPowerEncoding}</EnableIntelLowPowerHevcHwEncoder>
+      <DownMixAudioBoost>${toString cfg.transcoding.downMixAudioBoost}</DownMixAudioBoost>
+      <DownMixStereoAlgorithm>${cfg.transcoding.downMixStereoAlgorithm}</DownMixStereoAlgorithm>
       <EnableDecodingColorDepth10HevcRext>${boolToString cfg.transcoding.hardwareDecodingCodecs.hevcRExt10bit}</EnableDecodingColorDepth10HevcRext>
       <EnableDecodingColorDepth12HevcRext>${boolToString cfg.transcoding.hardwareDecodingCodecs.hevcRExt12bit}</EnableDecodingColorDepth12HevcRext>
       <HardwareDecodingCodecs>
@@ -347,6 +350,35 @@ in
             Requires i915 HuC firmware to be configured.
           '';
         };
+
+        downMixAudioBoost = mkOption {
+          type = number;
+          default = 2;
+          description = ''
+            Audio volume boost applied when downmixing surround sound to stereo.
+            A value of 1 means no boost.
+          '';
+        };
+
+        downMixStereoAlgorithm = mkOption {
+          type = enum [
+            "None"
+            "Dave750"
+            "NightmodeDialogue"
+            "Rfc7845"
+            "Ac4"
+          ];
+          default = "None";
+          description = ''
+            Algorithm used for downmixing surround sound audio to stereo.
+
+            - `"None"`: No special algorithm, use ffmpeg's default.
+            - `"Dave750"`: Algorithm by Dave_750 for 5.1/7.1 to stereo.
+            - `"NightmodeDialogue"`: Nightmode algorithm that boosts dialogue clarity.
+            - `"Rfc7845"`: Algorithm defined in RFC 7845 Section 5.1.1.5 (Opus spec).
+            - `"Ac4"`: AC-4 standard algorithm defined in ETSI TS 103 190.
+          '';
+        };
       };
     };
   };
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 4896c13d4eca..690a6a987811 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -41,6 +41,8 @@
             hevc = true;
             av1 = true;
           };
+          downMixAudioBoost = 2;
+          downMixStereoAlgorithm = "Dave750";
         };
       };
       environment.systemPackages = with pkgs; [ ffmpeg ];
@@ -178,6 +180,10 @@
           assert config.get("EnableDecodingColorDepth10HevcRext") == True, f"HEVC RExt 10bit: expected True, got '{config.get('EnableDecodingColorDepth10HevcRext')}'"
           assert config.get("EnableDecodingColorDepth12HevcRext") == True, f"HEVC RExt 12bit: expected True, got '{config.get('EnableDecodingColorDepth12HevcRext')}'"
 
+          # Stereo downmixing verification
+          assert config.get("DownMixAudioBoost") == 2, f"DownMix audio boost: expected 2, got '{config.get('DownMixAudioBoost')}'"
+          assert config.get("DownMixStereoAlgorithm") == "Dave750", f"DownMix stereo algorithm: expected 'Dave750', got '{config.get('DownMixStereoAlgorithm')}'"
+
           # Hardware decoding codecs verification
           decoding_codecs = config.get("HardwareDecodingCodecs", [])
           assert "h264" in decoding_codecs, f"h264 should be in HardwareDecodingCodecs, got {decoding_codecs}"
