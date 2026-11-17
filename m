From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openur-ffmpeg: init at 9.0.2.508
Date: Tue, 17 Nov 2026 15:38:16 +0000
Message-ID: <589560.patch.f3f1108ae39a@nixpkgs.nixlore.dev>
In-Reply-To: <589560@nixpkgs.nixlore.dev>
References: <589560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589560/commits/f3f1108ae39a3eecbc42a7c204f992a78a2b2a7b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openur-ffmpeg/package.nix | 113 ++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/op/openur-ffmpeg/package.nix

diff --git a/pkgs/by-name/op/openur-ffmpeg/package.nix b/pkgs/by-name/op/openur-ffmpeg/package.nix
new file mode 100644
index 000000000000..ce80b6722d5c
--- /dev/null
+++ b/pkgs/by-name/op/openur-ffmpeg/package.nix
@@ -0,0 +1,113 @@
+{
+  ffmpeg_9-headless,
+  fetchpatch2,
+  lib,
+}:
+
+let
+  version = "9.0.2.508";
+in
+
+(ffmpeg_9-headless.override {
+  inherit version;
+
+  buildFfmpeg = false;
+  buildFfplay = false;
+  buildAvdevice = false;
+  buildAvfilter = false;
+  buildPostproc = false;
+  buildSwresample = false;
+  buildSwscale = false;
+
+  withAlsa = false;
+  withAmf = false;
+  withAom = false;
+  withAss = false;
+  withBluray = false;
+  withBzlib = false;
+  withCudaLLVM = false;
+  withCuvid = false;
+  withDrm = false;
+  withDvdnav = false;
+  withDvdread = false;
+  withGmp = false;
+  withHarfbuzz = false;
+  withNetwork = false;
+  withNvcodec = false;
+  withFontconfig = false;
+  withFreetype = false;
+  withFribidi = false;
+  withGnutls = false;
+  withIconv = false;
+  withLzma = false;
+  withMp3lame = false;
+  withOpenapv = false;
+  withOpencl = false;
+  withOpenjpeg = false;
+  withOpenmpt = false;
+  withOpus = false;
+  withRist = false;
+  withSoxr = false;
+  withSpeex = false;
+  withSrt = false;
+  withSsh = false;
+  withSvtav1 = false;
+  withTheora = false;
+  withV4l2 = false;
+  withVaapi = false;
+  withVidStab = false;
+  withVorbis = false;
+  withVpx = false;
+  withVulkan = false;
+  withWebp = false;
+  withX264 = false;
+  withX265 = false;
+  withXml2 = false;
+  withXvid = false;
+  withZimg = false;
+  withZlib = false;
+  withZvbi = false;
+}).overrideAttrs
+  (old: {
+    pname = "openur-ffmpeg";
+
+    patches = old.patches ++ [
+      (fetchpatch2 {
+        name = "v8.0_dts_es_audio.patch";
+        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v8.0_dts_es_audio.patch";
+        hash = "sha256-w7aV2u9N44mKswzzP2bW8CtRa3F/iNMeeiYBM+Bq2XQ=";
+      })
+      (fetchpatch2 {
+        name = "v8.0_x2645_codec_tag.patch";
+        url = "https://github.com/Openur/ffprobe-static-build/raw/refs/tags/v${version}/patches/v8.0_x2645_codec_tag.patch";
+        hash = "sha256-Bg2cuVedA6zW95VO39UTpATkhWf22Moek9FhdQmYvvM=";
+      })
+    ];
+
+    configureFlags = old.configureFlags ++ [
+      "--extra-version=Openur"
+
+      # Disable unused functionalities
+      "--disable-encoders"
+      "--disable-muxers"
+      "--disable-protocols"
+      "--disable-bsfs"
+
+      # FFMpeg options - enable what we need
+      "--enable-protocol=file"
+      "--disable-decoder=ahx"
+      "--enable-bsf=av1_frame_split"
+      "--enable-bsf=av1_frame_merge"
+      "--enable-bsf=av1_metadata"
+    ];
+
+    doCheck = false;
+
+    meta = {
+      inherit (old.meta) license pkgConfigModules;
+      mainProgram = "ffprobe";
+      description = "${old.meta.description} (Openur fork)";
+      homepage = "https://github.com/Openur/ffprobe-static-build";
+      maintainers = with lib.maintainers; [ nyanloutre ];
+    };
+  })
