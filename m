From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: fix build with FFmpeg 9
Date: Thu, 13 Aug 2026 13:26:09 +0000
Message-ID: <552299.patch.2270143faeb4@nixpkgs.nixlore.dev>
In-Reply-To: <552299@nixpkgs.nixlore.dev>
References: <552299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552299/commits/2270143faeb4144e6d6340f1abe4735847701777
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/ffmpeg-9-pix-fmts.patch | 13 +++++++++++++
 pkgs/by-name/rp/rpcs3/package.nix             |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpcs3/ffmpeg-9-pix-fmts.patch

diff --git a/pkgs/by-name/rp/rpcs3/ffmpeg-9-pix-fmts.patch b/pkgs/by-name/rp/rpcs3/ffmpeg-9-pix-fmts.patch
new file mode 100644
index 000000000000..31fe8b265a45
--- /dev/null
+++ b/pkgs/by-name/rp/rpcs3/ffmpeg-9-pix-fmts.patch
@@ -0,0 +1,13 @@
+diff --git a/rpcs3/rpcs3qt/recording_settings_dialog.cpp b/rpcs3/rpcs3qt/recording_settings_dialog.cpp
+--- a/rpcs3/rpcs3qt/recording_settings_dialog.cpp
++++ b/rpcs3/rpcs3qt/recording_settings_dialog.cpp
+@@ -31,9 +31,6 @@ static std::vector<const AVCodec*> get_video_codecs(const AVOutputFormat* fmt)
+ 	void* opaque = nullptr;
+ 	while (const AVCodec* codec = av_codec_iterate(&opaque))
+ 	{
+-		if (!codec->pix_fmts)
+-			continue;
+-
+ 		if (codec->capabilities & AV_CODEC_CAP_EXPERIMENTAL)
+ 			continue;
+ 
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index b4518e0a27b6..7512f439e6c4 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
+  patches = [
+    # FFmpeg 9 removed AVCodec.pix_fmts; drop the check (RPCS3/rpcs3@a8dd0535935a).
+    ./ffmpeg-9-pix-fmts.patch
+  ];
+
   preConfigure = ''
     cat > ./rpcs3/git-version.h <<EOF
     #define RPCS3_GIT_VERSION "nixpkgs-${lib.sources.shortRev finalAttrs.src.rev}"
