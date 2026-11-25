From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.mediastreamer2: ffmpeg_4 -> ffmpeg
Date: Wed, 25 Nov 2026 02:24:04 +0000
Message-ID: <592787.patch.b0cf632fd41e@nixpkgs.nixlore.dev>
In-Reply-To: <592787@nixpkgs.nixlore.dev>
References: <592787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592787/commits/b0cf632fd41eabbef81f2a74273e307d4d386c75
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../linphone/mediastreamer2/default.nix       |  19 +++-
 .../ffmpeg-decoder-alloc-context.patch        | 104 ++++++++++++++++++
 2 files changed, 121 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/ffmpeg-decoder-alloc-context.patch

diff --git a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
index cc90b0138a50..e2ca8312f91c 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/default.nix
@@ -1,7 +1,8 @@
 {
   bctoolbox,
   bzrtp,
-  ffmpeg_4,
+  fetchpatch,
+  ffmpeg,
   glew,
   gsm,
   lib,
@@ -32,6 +33,20 @@ mkLinphoneDerivation (finalAttrs: {
     # plugin directory with desired plugins and wrap executables so that the
     # environment variable points to that directory.
     ./plugins_dir.patch
+
+    # Port to the FFmpeg 5+ API, from OpenMandriva
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/OpenMandrivaAssociation/mediastreamer/ccb74d4e23946ed0e63a4409c5524165a51eabb8/mediastreamer2-5.0.66-ffmpeg-6.0.patch";
+      hash = "sha256-/2dijreltg9WDtzXpnH1T+xRVgDPWHGO3j2OzzxKek8=";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/OpenMandrivaAssociation/mediastreamer/ccb74d4e23946ed0e63a4409c5524165a51eabb8/mediastreamer2-5.4.106-ffmpeg-8.patch";
+      hash = "sha256-PicfYfwAxN78afHB2HzbOm45O/6zPU2jkhdaL67+axA=";
+    })
+    # Fix the FFmpeg port's decoder: allocate the AVCodecContext (an embedded one
+    # has no defaults and crashes on a NULL get_format) and set the MPEG-4
+    # config as extradata before opening the codec (FFmpeg ignores it after)
+    ./ffmpeg-decoder-alloc-context.patch
   ];
 
   nativeBuildInputs = [
@@ -46,7 +61,7 @@ mkLinphoneDerivation (finalAttrs: {
     bzrtp
     ortp
 
-    ffmpeg_4
+    ffmpeg
     glew
     libsm
     libx11
diff --git a/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/ffmpeg-decoder-alloc-context.patch b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/ffmpeg-decoder-alloc-context.patch
new file mode 100644
index 000000000000..396fcd89c38d
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/mediastreamer2/ffmpeg-decoder-alloc-context.patch
@@ -0,0 +1,104 @@
+diff --git a/src/videofilters/videodec.c b/src/videofilters/videodec.c
+index 80741cb..002fa3e 100644
+--- a/src/videofilters/videodec.c
++++ b/src/videofilters/videodec.c
+@@ -47,7 +47,7 @@
+ extern void ms_ffmpeg_check_init(void);
+ 
+ typedef struct DecState {
+-	AVCodecContext av_context;
++	AVCodecContext *av_context;
+ 	const AVCodec *av_codec;
+ 	enum CodecID codec;
+ 	mblk_t *input;
+@@ -67,7 +67,7 @@ static void dec_init(MSFilter *f, enum CodecID cid) {
+ 	DecState *s = (DecState *)ms_new0(DecState, 1);
+ 	ms_ffmpeg_check_init();
+ 
+-	avcodec_get_context_defaults3(&s->av_context, NULL);
++	s->av_context = avcodec_alloc_context3(NULL);
+ 	s->allocator = ms_yuv_buf_allocator_new();
+ 	s->av_codec = NULL;
+ 	s->codec = cid;
+@@ -118,10 +118,8 @@ static void dec_uninit(MSFilter *f) {
+ 		av_frame_free(&s->orig);
+ 		s->orig = NULL;
+ 	}
+-	if (s->av_context.codec != NULL) {
+-		if(avcodec_is_open(&s->av_context))
+-			avcodec_flush_buffers(&s->av_context);
+-		s->av_context.codec = NULL;
++	if (s->av_context != NULL) {
++		avcodec_free_context(&s->av_context);
+ 	}
+ 	ms_yuv_buf_allocator_free(s->allocator);
+ 	if (s->input != NULL) freemsg(s->input);
+@@ -160,17 +158,21 @@ static void dec_preprocess(MSFilter *f) {
+ 
+ 	s->first_image_decoded = FALSE;
+ 	ms_average_fps_init(&s->fps, "Video decoder: FPS: %f");
+-	if (s->av_context.codec == NULL) {
++	if (s->av_context->codec == NULL) {
+ 		/* we must know picture size before initializing snow decoder*/
+ #if HAVE_AVCODEC_SNOW
+ 		if (s->codec != CODEC_ID_SNOW) {
+ #endif
+-			error = avcodec_open2(&s->av_context, s->av_codec, NULL);
+-			if (error != 0) ms_error("avcodec_open() failed: %i", error);
++			/* FFmpeg only reads extradata when opening the codec, and frees it with the context */
+ 			if (s->codec == CODEC_ID_MPEG4 && s->dci_size > 0) {
+-				s->av_context.extradata = s->dci;
+-				s->av_context.extradata_size = s->dci_size;
++				s->av_context->extradata = av_mallocz(s->dci_size + AV_INPUT_BUFFER_PADDING_SIZE);
++				if (s->av_context->extradata != NULL) {
++					memcpy(s->av_context->extradata, s->dci, s->dci_size);
++					s->av_context->extradata_size = s->dci_size;
++				}
+ 			}
++			error = avcodec_open2(s->av_context, s->av_codec, NULL);
++			if (error != 0) ms_error("avcodec_open() failed: %i", error);
+ #if HAVE_AVCODEC_SNOW
+ 		}
+ #else
+@@ -259,13 +261,13 @@ static mblk_t *parse_snow_header(DecState *s, mblk_t *inm) {
+ 		uint32_t h = ntohl(*(uint32_t *)inm->b_rptr);
+ 		if (!s->snow_initialized) {
+ 			int error;
+-			s->av_context.width = h >> 16;
+-			s->av_context.height = h & 0xffff;
+-			error = avcodec_open2(&s->av_context, s->av_codec, NULL);
++			s->av_context->width = h >> 16;
++			s->av_context->height = h & 0xffff;
++			error = avcodec_open2(s->av_context, s->av_codec, NULL);
+ 			if (error != 0) ms_error("avcodec_open() failed for snow: %i", error);
+ 			else {
+ 				s->snow_initialized = TRUE;
+-				ms_message("Snow decoder initialized,size=%ix%i", s->av_context.width, s->av_context.height);
++				ms_message("Snow decoder initialized,size=%ix%i", s->av_context->width, s->av_context->height);
+ 			}
+ 		}
+ 		inm->b_rptr += 4;
+@@ -559,7 +561,7 @@ static mblk_t *read_rfc2435_header(DecState *s, mblk_t *inm) {
+ }
+ 
+ static mblk_t *get_as_yuvmsg(MSFilter *f, DecState *s, AVFrame *orig) {
+-	AVCodecContext *ctx = &s->av_context;
++	AVCodecContext *ctx = s->av_context;
+ 	mblk_t *yuv_msg;
+ 
+ 	if (ctx->width == 0 || ctx->height == 0) {
+@@ -655,11 +657,11 @@ static void dec_process_frame(MSFilter *f, mblk_t *inm) {
+ 				pkt.size = remain;
+ 				pkt.pts = frame_ts;
+ #if LIBAVCODEC_VERSION_MAJOR < 59
+-				len = avcodec_decode_video2(&s->av_context, s->orig, &got_picture, &pkt);
++				len = avcodec_decode_video2(s->av_context, s->orig, &got_picture, &pkt);
+ #else
+-				int ret = avcodec_receive_frame(&s->av_context, s->orig);
++				int ret = avcodec_receive_frame(s->av_context, s->orig);
+ 				got_picture = (ret == 0);
+-				ret = avcodec_send_packet(&s->av_context, &pkt);
++				ret = avcodec_send_packet(s->av_context, &pkt);
+ 				if (ret < 0)
+ 					len = ret;
+ 				else
