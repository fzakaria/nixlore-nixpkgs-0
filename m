From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openboard: fix build with ffmpeg 9
Date: Fri, 14 Aug 2026 01:38:47 +0000
Message-ID: <552497.patch.0abd546fa4a4@nixpkgs.nixlore.dev>
In-Reply-To: <552497@nixpkgs.nixlore.dev>
References: <552497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552497/commits/0abd546fa4a49432012da6351452d8c09775925b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openboard/ffmpeg-9-compat.patch        | 22 +++++++++++++++++++
 pkgs/by-name/op/openboard/package.nix         |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/op/openboard/ffmpeg-9-compat.patch

diff --git a/pkgs/by-name/op/openboard/ffmpeg-9-compat.patch b/pkgs/by-name/op/openboard/ffmpeg-9-compat.patch
new file mode 100644
index 000000000000..b8eedb785d21
--- /dev/null
+++ b/pkgs/by-name/op/openboard/ffmpeg-9-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/src/podcast/ffmpeg/UBFFmpegVideoEncoder.cpp b/src/podcast/ffmpeg/UBFFmpegVideoEncoder.cpp
+index 24451f27..50e06801 100644
+--- a/src/podcast/ffmpeg/UBFFmpegVideoEncoder.cpp
++++ b/src/podcast/ffmpeg/UBFFmpegVideoEncoder.cpp
+@@ -448,9 +448,17 @@ bool UBFFmpegVideoEncoder::init()
+         }
+ 
+         c->bit_rate = 96000;
++#if LIBAVCODEC_VERSION_MAJOR >= 61
++        const AVSampleFormat *sampleFormats = nullptr;
++        int nbSampleFormats = 0;
++        avcodec_get_supported_config(c, audioCodec, AV_CODEC_CONFIG_SAMPLE_FORMAT, 0, (const void **)&sampleFormats, &nbSampleFormats);
++        c->sample_fmt  = (sampleFormats && nbSampleFormats) ? sampleFormats[0] : AV_SAMPLE_FMT_FLTP;
++#else
+         c->sample_fmt  = audioCodec->sample_fmts ? audioCodec->sample_fmts[0] : AV_SAMPLE_FMT_FLTP;// FLTP by default for AAC
++#endif
+         c->sample_rate = mAudioSampleRate;
+ 
++
+ #if LIBAVUTIL_VERSION_INT < AV_VERSION_INT(57, 25, 100)
+         c->channel_layout = AV_CH_LAYOUT_STEREO;
+         c->channels  = av_get_channel_layout_nb_channels(c->channel_layout);
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index ee2fd8646c40..bb7d64191118 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./poppler-26-compat.patch # https://github.com/OpenBoard-org/OpenBoard/pull/1474
+    ./ffmpeg-9-compat.patch # https://github.com/OpenBoard-org/OpenBoard/issues/1519
   ];
 
   postPatch = ''
