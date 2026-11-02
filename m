From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Mon, 02 Nov 2026 06:01:08 +0000
Message-ID: <580322.c6570268862@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6570268862
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed the build logs cause they all succeeded, but here's the output from the 595 drivers

Results on RTX 3090, driver 595.112.07 (nvenc API 13.0):

- ffmpeg alone: `h264_nvenc` works on ffmpeg_7, _8 and _9 (ffmpeg 9 loads nvenc 13.0 and encodes fine)
- gsr 6.1.6 (PR): works with ffmpeg_7/_8; ffmpeg_9 fails with the “requires nvenc api 13.1” warning, codecs dropped, exit 54
- gsr 6.1.4 (unstable, ffmpeg 9.0.2): same failure, so it’s pre-existing, not from this PR
- gsr 6.0.0 (before the checks): nvenc recording works with ffmpeg_7/_8/_9

seems like the easiest solution is to just drop down to `ffmpeg_8`. the second thing you could do is just patch the check so it doesnt drop the codecs entirely

this is just an upstream issue it seems. will definitely have to raise it with upstream. It's also not a blocker cause it exists before your patch

ffmpeg alone:
```zsh
595.112.07
=== ffmpeg only: ffmpeg_7
fetching github input 'github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1'
this path will be fetched (1.75 MiB download, 1.76 MiB unpacked):
  /nix/store/4mkdcmbcglm36h2cvm7ql4q530c0scnf-ffmpeg-7.1.5-man
copying path '/nix/store/4mkdcmbcglm36h2cvm7ql4q530c0scnf-ffmpeg-7.1.5-man' from 'https://cache.nixos.org'...
[Parsed_testsrc2_0 @ 0x5c087a52b180] size:1280x720 rate:30/1 duration:-1.000000 sar:1/1
Input #0, lavfi, from 'testsrc2=s=1280x720:r=30':
  Duration: N/A, start: 0.000000, bitrate: N/A
  Stream #0:0: Video: wrapped_avframe, 1 reference frame, yuv420p, 1280x720 [SAR 1:1 DAR 16:9], 30 fps, 30 tbr, 30 tbn
[out#0/null @ 0x5c087a52e340] No explicit maps, mapping streams automatically...
[vost#0:0/h264_nvenc @ 0x5c087a52ea80] Created video stream from input stream 0:0
Stream mapping:
  Stream #0:0 -> #0:0 (wrapped_avframe (native) -> h264 (h264_nvenc))
[vost#0:0/h264_nvenc @ 0x5c087a52ea80] Starting thread...
[vf#0:0 @ 0x5c087a549bc0] Starting thread...
[vist#0:0/wrapped_avframe @ 0x5c087a52e1c0] [dec:wrapped_avframe @ 0x5c087a54adc0] Starting thread...
[in#0/lavfi @ 0x5c087a528140] Starting thread...
Press [q] to stop, [?] for help
[graph -1 input from stream 0:0 @ 0x759690003b40] w:1280 h:720 pixfmt:yuv420p tb:1/30 fr:30/1 sar:1/1 csp:unknown range:unknown
[graph -1 input from stream 0:0 @ 0x759690003b40] video frame properties congruent with link at pts_time: 0
[h264_nvenc @ 0x5c087a52bbc0] Loaded Nvenc version 13.0
[h264_nvenc @ 0x5c087a52bbc0] Nvenc initialized successfully
[h264_nvenc @ 0x5c087a52bbc0] 1 CUDA capable devices found
[h264_nvenc @ 0x5c087a52bbc0] [ GPU #0 - < NVIDIA GeForce RTX 3090 > has Compute SM 8.6 ]
[h264_nvenc @ 0x5c087a52bbc0] supports NVENC
Output #0, null, to 'pipe:':
  Metadata:
    encoder         : Lavf61.7.103
  Stream #0:0: Video: h264 (Main), 1 reference frame, yuv420p(tv, progressive), 1280x720 [SAR 1:1 DAR 16:9], q=2-31, 2000 kb/s, 30 fps, 30 tbn
      Metadata:
        encoder         : Lavc61.19.101 h264_nvenc
      Side data:
        cpb: bitrate max/min/avg: 0/0/2000000 buffer size: 4000000 vbv_delay: N/A
[out#0/null @ 0x5c087a52e340] Starting thread...
[vf#0:0 @ 0x5c087a549bc0] Filtergraph returned EOF, finishing
[vf#0:0 @ 0x5c087a549bc0] All consumers returned EOF
[vf#0:0 @ 0x5c087a549bc0] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x5c087a52e1c0] [dec:wrapped_avframe @ 0x5c087a54adc0] Decoder returned EOF, finishing
[vist#0:0/wrapped_avframe @ 0x5c087a52e1c0] [dec:wrapped_avframe @ 0x5c087a54adc0] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x5c087a52e1c0] All consumers of this stream are done
[in#0/lavfi @ 0x5c087a528140] All consumers are done
[in#0/lavfi @ 0x5c087a528140] Terminating thread with return code 0 (success)
[vost#0:0/h264_nvenc @ 0x5c087a52ea80] Encoder thread received EOF
[vost#0:0/h264_nvenc @ 0x5c087a52ea80] Terminating thread with return code 0 (success)
[out#0/null @ 0x5c087a52e340] All streams finished
[out#0/null @ 0x5c087a52e340] Terminating thread with return code 0 (success)
[out#0/null @ 0x5c087a52e340] Output file #0 (pipe:):
[out#0/null @ 0x5c087a52e340]   Output stream #0:0 (video): 60 frames encoded; 60 packets muxed (753484 bytes); 
[out#0/null @ 0x5c087a52e340]   Total: 60 packets (753484 bytes) muxed
[out#0/null @ 0x5c087a52e340] video:736KiB audio:0KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing overhead: unknown
frame=   60 fps=0.0 q=33.0 Lsize=N/A time=00:00:01.90 bitrate=N/A speed=8.55x    
[h264_nvenc @ 0x5c087a52bbc0] Nvenc unloaded
[in#0/lavfi @ 0x5c087a528140] Input file #0 (testsrc2=s=1280x720:r=30):
[in#0/lavfi @ 0x5c087a528140]   Input stream #0:0 (video): 79 packets read (34760 bytes); 70 frames decoded; 0 decode errors; 
[in#0/lavfi @ 0x5c087a528140]   Total: 79 packets (34760 bytes) demuxed
exit code: 0
=== ffmpeg only: ffmpeg_8
fetching github input 'github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1'
these 2 paths will be fetched (2.15 MiB download, 2.88 MiB unpacked):
  /nix/store/43g1rm27508alq8dl1d09zrn47wsixg4-ffmpeg-8.1.3-bin
  /nix/store/xvjlvqsw3924s89i0ddwlvyx590s2cki-ffmpeg-8.1.3-man
copying path '/nix/store/xvjlvqsw3924s89i0ddwlvyx590s2cki-ffmpeg-8.1.3-man' from 'https://cache.nixos.org'...
copying path '/nix/store/43g1rm27508alq8dl1d09zrn47wsixg4-ffmpeg-8.1.3-bin' from 'https://cache.nixos.org'...
[Parsed_testsrc2_0 @ 0x58eef013ba00] size:1280x720 rate:30/1 duration:-1.000000 sar:1/1
Input #0, lavfi, from 'testsrc2=s=1280x720:r=30':
  Duration: N/A, start: 0.000000, bitrate: N/A
  Stream #0:0: Video: wrapped_avframe, 1 reference frame, yuv420p, 1280x720 [SAR 1:1 DAR 16:9], 30 fps, 30 tbr, 30 tbn
[out#0/null @ 0x58eef013ed40] No explicit maps, mapping streams automatically...
[vost#0:0/h264_nvenc @ 0x58eef013f0c0] Created video stream from input stream 0:0
Stream mapping:
  Stream #0:0 -> #0:0 (wrapped_avframe (native) -> h264 (h264_nvenc))
[vost#0:0/h264_nvenc @ 0x58eef013f0c0] Starting thread...
[vf#0:0 @ 0x58eef015aa80] Starting thread...
[vist#0:0/wrapped_avframe @ 0x58eef013eb80] [dec:wrapped_avframe @ 0x58eef015bf80] Starting thread...
[in#0/lavfi @ 0x58eef0138d80] Starting thread...
Press [q] to stop, [?] for help
[graph -1 input from stream 0:0 @ 0x7ded600038c0] w:1280 h:720 pixfmt:yuv420p tb:1/30 fr:30/1 sar:1/1 csp:unknown range:unknown alpha:unspecified
[graph -1 input from stream 0:0 @ 0x7ded600038c0] video frame properties congruent with link at pts_time: 0
[h264_nvenc @ 0x58eef013f6c0] Loaded Nvenc version 13.0
[h264_nvenc @ 0x58eef013f6c0] Nvenc initialized successfully
[h264_nvenc @ 0x58eef013f6c0] 1 CUDA capable devices found
[h264_nvenc @ 0x58eef013f6c0] [ GPU #0 - < NVIDIA GeForce RTX 3090 > has Compute SM 8.6 ]
[h264_nvenc @ 0x58eef013f6c0] supports NVENC
Output #0, null, to 'pipe:':
  Metadata:
    encoder         : Lavf62.12.103
  Stream #0:0: Video: h264 (Main), 1 reference frame, yuv420p(tv, progressive), 1280x720 [SAR 1:1 DAR 16:9], q=2-31, 2000 kb/s, 30 fps, 30 tbn
    Metadata:
      encoder         : Lavc62.28.103 h264_nvenc
    Side data:
      CPB properties: bitrate max/min/avg: 0/0/2000000 buffer size: 4000000 vbv_delay: N/A
[out#0/null @ 0x58eef013ed40] Starting thread...
[vf#0:0 @ 0x58eef015aa80] Filtergraph returned EOF, finishing
[vf#0:0 @ 0x58eef015aa80] All consumers returned EOF
[vf#0:0 @ 0x58eef015aa80] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x58eef013eb80] [dec:wrapped_avframe @ 0x58eef015bf80] Decoder returned EOF, finishing
[vist#0:0/wrapped_avframe @ 0x58eef013eb80] [dec:wrapped_avframe @ 0x58eef015bf80] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x58eef013eb80] All consumers of this stream are done
[in#0/lavfi @ 0x58eef0138d80] All consumers are done
[in#0/lavfi @ 0x58eef0138d80] Terminating thread with return code 0 (success)
[vost#0:0/h264_nvenc @ 0x58eef013f0c0] [enc:h264_nvenc @ 0x58eef013d640] Encoder thread received EOF
[vost#0:0/h264_nvenc @ 0x58eef013f0c0] Terminating thread with return code 0 (success)
[out#0/null @ 0x58eef013ed40] All streams finished
[out#0/null @ 0x58eef013ed40] Terminating thread with return code 0 (success)
[out#0/null @ 0x58eef013ed40] Output file #0 (pipe:):
[out#0/null @ 0x58eef013ed40]   Output stream #0:0 (video): 60 frames encoded; 60 packets muxed (753487 bytes); 
[out#0/null @ 0x58eef013ed40]   Total: 60 packets (753487 bytes) muxed
[out#0/null @ 0x58eef013ed40] video:736KiB audio:0KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing overhead: unknown
frame=   60 fps=0.0 q=33.0 Lsize=N/A time=00:00:01.90 bitrate=N/A speed=8.02x elapsed=0:00:00.23    
[h264_nvenc @ 0x58eef013f6c0] Nvenc unloaded
[in#0/lavfi @ 0x58eef0138d80] Input file #0 (testsrc2=s=1280x720:r=30):
[in#0/lavfi @ 0x58eef0138d80]   Input stream #0:0 (video): 73 packets read (30952 bytes); 64 frames decoded; 0 decode errors; 
[in#0/lavfi @ 0x58eef0138d80]   Total: 73 packets (30952 bytes) demuxed

Exiting with exit code 0
exit code: 0
=== ffmpeg only: ffmpeg_9
fetching github input 'github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1'
this path will be fetched (1.82 MiB download, 1.85 MiB unpacked):
  /nix/store/53ksg6i5ip9li5cz5bf60k313fvn8r6h-ffmpeg-9.0.2-man
copying path '/nix/store/53ksg6i5ip9li5cz5bf60k313fvn8r6h-ffmpeg-9.0.2-man' from 'https://cache.nixos.org'...
[Parsed_testsrc2_0 @ 0x63fea5f1da00] size:1280x720 rate:30/1 duration:-1.000000 sar:1/1
Input #0, lavfi, from 'testsrc2=s=1280x720:r=30':
  Duration: N/A, start: 0.000000, bitrate: N/A
  Stream #0:0: Video: wrapped_avframe, 1 reference frame, yuv420p, 1280x720 [SAR 1:1 DAR 16:9], 30 fps, 30 tbr, 30 tbn
[out#0/null @ 0x63fea5f20cc0] No explicit maps, mapping streams automatically...
[vost#0:0/h264_nvenc @ 0x63fea5f21040] Created video stream from input stream 0:0
Stream mapping:
  Stream #0:0 -> #0:0 (wrapped_avframe (native) -> h264 (h264_nvenc))
[vost#0:0/h264_nvenc @ 0x63fea5f21040] Starting thread...
[vf#0:0 @ 0x63fea5f3ca40] Starting thread...
[vist#0:0/wrapped_avframe @ 0x63fea5f20b40] [dec:wrapped_avframe @ 0x63fea5f3dd80] Starting thread...
[in#0/lavfi @ 0x63fea5f1ad80] Starting thread...
Press [q] to stop, [?] for help
[graph -1 input from stream 0:0 @ 0x7013c80038c0] w:1280 h:720 pixfmt:yuv420p tb:1/30 fr:30/1 sar:1/1 csp:unknown range:unknown alpha:unspecified
[graph -1 input from stream 0:0 @ 0x7013c80038c0] video frame properties congruent with link at pts_time: 0
[h264_nvenc @ 0x63fea5f21680] Loaded Nvenc version 13.0
[h264_nvenc @ 0x63fea5f21680] Nvenc initialized successfully
[h264_nvenc @ 0x63fea5f21680] 1 CUDA capable devices found
[h264_nvenc @ 0x63fea5f21680] [ GPU #0 - < NVIDIA GeForce RTX 3090 > has Compute SM 8.6 ]
[h264_nvenc @ 0x63fea5f21680] supports NVENC
Output #0, null, to 'pipe:':
  Metadata:
    encoder         : Lavf63.1.102
  Stream #0:0: Video: h264 (High), 1 reference frame, yuv420p(tv, progressive), 1280x720 [SAR 1:1 DAR 16:9], q=2-31, 2000 kb/s, 30 fps, 30 tbn
    Metadata:
      encoder         : Lavc63.1.102 h264_nvenc
    Side data:
      CPB properties: bitrate max/min/avg: 0/0/2000000 buffer size: 4000000 vbv_delay: N/A
[out#0/null @ 0x63fea5f20cc0] Starting thread...
[vf#0:0 @ 0x63fea5f3ca40] Filtergraph returned EOF, finishing
[vf#0:0 @ 0x63fea5f3ca40] All consumers returned EOF
[vf#0:0 @ 0x63fea5f3ca40] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x63fea5f20b40] [dec:wrapped_avframe @ 0x63fea5f3dd80] Decoder returned EOF, finishing
[vist#0:0/wrapped_avframe @ 0x63fea5f20b40] [dec:wrapped_avframe @ 0x63fea5f3dd80] Terminating thread with return code 0 (success)
[vist#0:0/wrapped_avframe @ 0x63fea5f20b40] All consumers of this stream are done
[in#0/lavfi @ 0x63fea5f1ad80] All consumers are done
[in#0/lavfi @ 0x63fea5f1ad80] Terminating thread with return code 0 (success)
[vost#0:0/h264_nvenc @ 0x63fea5f21040] [enc:h264_nvenc @ 0x63fea5f1f680] Encoder thread received EOF
[vost#0:0/h264_nvenc @ 0x63fea5f21040] Terminating thread with return code 0 (success)
[out#0/null @ 0x63fea5f20cc0] All streams finished
[out#0/null @ 0x63fea5f20cc0] Terminating thread with return code 0 (success)
[out#0/null @ 0x63fea5f20cc0] Output file #0 (pipe:):
[out#0/null @ 0x63fea5f20cc0]   Output stream #0:0 (video): 60 frames encoded; 60 packets muxed (752174 bytes); 
[out#0/null @ 0x63fea5f20cc0]   Total: 60 packets (752174 bytes) muxed
[out#0/null @ 0x63fea5f20cc0] video:735KiB audio:0KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing overhead: unknown
frame=   60 fps=0.0 q=33.0 Lsize=N/A time=00:00:01.90 bitrate=N/A speed=8.22x elapsed=0:00:00.23    
[h264_nvenc @ 0x63fea5f21680] Nvenc unloaded
[in#0/lavfi @ 0x63fea5f1ad80] Input file #0 (testsrc2=s=1280x720:r=30):
[in#0/lavfi @ 0x63fea5f1ad80]   Input stream #0:0 (video): 73 packets read (30952 bytes); 64 frames decoded; 0 decode errors; 
[in#0/lavfi @ 0x63fea5f1ad80]   Total: 73 packets (30952 bytes) demuxed

Exiting with exit code 0
exit code: 0
```
gsr PR:
```zsh
=== gsr PR: ffmpeg_7 on HDMI-A-1
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.1.6
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264
h264_software
hevc
hevc_hdr
hevc_10bit
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=containers
mp4
mkv
webm
flv
mov
ts
m3u8
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: the monitor "HDMI-A-1" is connected to /dev/dri/card1, capturing and encoding on that gpu
gsr warning: your FFmpeg version is known to be buggy (it doesn't have working hybrid_fragmented movflags). If you experience stutter in the mp4 file then update your FFmpeg to at least version 8 or record to a mkv file
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/0331s1shqr7fkg1ws3yv7vs9fgjpmd6s-gpu-screen-recorder-6.1.6/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[h264_nvenc @ 0x55baa9bc3580] ignoring invalid SAR: 0/0
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
/tmp/gsr-ffmpeg_7.mp4
exit code: 124

=== gsr PR: ffmpeg_8 on HDMI-A-1
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.1.6
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264
h264_software
hevc
hevc_hdr
hevc_10bit
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=containers
mp4
mkv
webm
flv
mov
ts
m3u8
whip
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: the monitor "HDMI-A-1" is connected to /dev/dri/card1, capturing and encoding on that gpu
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/3nwx088kwj93ryqmpnw9ai35sgy29snc-gpu-screen-recorder-6.1.6/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[h264_nvenc @ 0x5e7c9c622640] ignoring invalid SAR: 0/0
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
/tmp/gsr-ffmpeg_8.mp4
exit code: 124
fetching github input 'github:keenanweaver/nixpkgs/ef5d4793f05fd00494a917424e657552864231f1'
/nix/store/lmyqki74957vsjv2jxavzgp11n5hk2ki-gpu-screen-recorder-6.1.6
=== gsr PR: ffmpeg_9 on HDMI-A-1
gsr warning: gsr_get_supported_video_codecs_nvenc: your nvidia driver only supports nvenc api version 13.0 but the FFmpeg version on your system requires nvenc api version 13.1. You can workaround this problem by using an older version of FFmpeg or by using the flatpak or AppImage version of GPU Screen Recorder or by compiling GPU Screen Recorder from source with the -Dffmpeg_static=true meson option.
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.1.6
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264_software
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=containers
mp4
mkv
webm
flv
mov
ts
m3u8
whip
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: the monitor "HDMI-A-1" is connected to /dev/dri/card1, capturing and encoding on that gpu
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/lmyqki74957vsjv2jxavzgp11n5hk2ki-gpu-screen-recorder-6.1.6/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
gsr warning: gsr_get_supported_video_codecs_nvenc: your nvidia driver only supports nvenc api version 13.0 but the FFmpeg version on your system requires nvenc api version 13.1. You can workaround this problem by using an older version of FFmpeg or by using the flatpak or AppImage version of GPU Screen Recorder or by compiling GPU Screen Recorder from source with the -Dffmpeg_static=true meson option.
gsr error: selected video codec h264 is not supported by your hardware
gsr error: your gpu does not support 'h264' video codec. If you are sure that your gpu does support 'h264' video encoding and you are using an AMD/Intel GPU,
  then make sure you have installed the GPU specific vaapi packages (intel-media-driver, libva-intel-driver, libva-mesa-driver and linux-firmware).
  It's also possible that your distro has disabled hardware accelerated video encoding for 'h264' video codec.
  This may be the case on corporate distros such as Manjaro, Fedora or OpenSUSE.
  You can test this by running 'vainfo | grep VAEntrypointEncSlice' to see if it matches any H264/HEVC/AV1/VP8/VP9 profile.
  On such distros, you need to manually install mesa from source to enable H264/HEVC hardware acceleration, or use a more user friendly distro. Alternatively record with AV1 if supported by your GPU.
  You can alternatively use the flatpak version of GPU Screen Recorder (https://flathub.org/apps/com.dec05eba.gpu_screen_recorder) which bypasses system issues with patented H264/HEVC codecs.
  If your GPU doesn't support hardware accelerated video encoding then you can use '-fallback-cpu-encoding yes' option to encode with your cpu instead.
exit code: 54
```
gsr unstable:
```zsh
=== gsr unstable on HDMI-A-1
gsr warning: gsr_get_supported_video_codecs_nvenc: your nvidia driver only supports nvenc api version 13.0 but the FFmpeg version on your system requires nvenc api version 13.1. You can workaround this problem by using an older version of FFmpeg or by using the flatpak or AppImage version of GPU Screen Recorder or by compiling GPU Screen Recorder from source with the -Dffmpeg_static=true meson option.
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.1.4
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264_software
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=containers
mp4
mkv
webm
flv
mov
ts
m3u8
whip
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: the monitor "HDMI-A-1" is connected to /dev/dri/card1, capturing and encoding on that gpu
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/sjlks50ppy31431rpkpqnr5x4i891rkv-gpu-screen-recorder-6.1.4/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
gsr warning: gsr_get_supported_video_codecs_nvenc: your nvidia driver only supports nvenc api version 13.0 but the FFmpeg version on your system requires nvenc api version 13.1. You can workaround this problem by using an older version of FFmpeg or by using the flatpak or AppImage version of GPU Screen Recorder or by compiling GPU Screen Recorder from source with the -Dffmpeg_static=true meson option.
gsr error: selected video codec h264 is not supported by your hardware
gsr error: your gpu does not support 'h264' video codec. If you are sure that your gpu does support 'h264' video encoding and you are using an AMD/Intel GPU,
  then make sure you have installed the GPU specific vaapi packages (intel-media-driver, libva-intel-driver, libva-mesa-driver and linux-firmware).
  It's also possible that your distro has disabled hardware accelerated video encoding for 'h264' video codec.
  This may be the case on corporate distros such as Manjaro, Fedora or OpenSUSE.
  You can test this by running 'vainfo | grep VAEntrypointEncSlice' to see if it matches any H264/HEVC/AV1/VP8/VP9 profile.
  On such distros, you need to manually install mesa from source to enable H264/HEVC hardware acceleration, or use a more user friendly distro. Alternatively record with AV1 if supported by your GPU.
  You can alternatively use the flatpak version of GPU Screen Recorder (https://flathub.org/apps/com.dec05eba.gpu_screen_recorder) which bypasses system issues with patented H264/HEVC codecs.
  If your GPU doesn't support hardware accelerated video encoding then you can use '-fallback-cpu-encoding yes' option to encode with your cpu instead.
exit code: 54
```
pre-ffmpeg checks:
```zsh
595.112.07
=== ffmpeg_9 on HDMI-A-1
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.0.0
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264
h264_software
hevc
hevc_hdr
hevc_10bit
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/6x3yqm5m2lln5wj3qzj77ag0919pi7ba-gpu-screen-recorder-6.0.0/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[h264_nvenc @ 0x5a1b85d94940] ignoring invalid SAR: 0/0
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
gsr info: update fps: 61, damage fps: 61
/tmp/gsr600-ffmpeg_9.mp4
exit code: 124

=== ffmpeg_8 on HDMI-A-1
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.0.0
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264
h264_software
hevc
hevc_hdr
hevc_10bit
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/9j8vq140ahq862hxz4fysqpglj9x5rwb-gpu-screen-recorder-6.0.0/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[h264_nvenc @ 0x6207ccc4ab40] ignoring invalid SAR: 0/0
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
/tmp/gsr600-ffmpeg_8.mp4
exit code: 124

=== ffmpeg_7 on HDMI-A-1
section=system_info
display_server|wayland
supports_app_audio|yes
is_steam_deck|no
gsr_version|6.0.0
section=gpu_info
vendor|nvidia
card_path|/dev/dri/card1
section=video_codecs
h264
h264_software
hevc
hevc_hdr
hevc_10bit
h264_vulkan
hevc_vulkan
hevc_hdr_vulkan
hevc_10bit_vulkan
section=image_formats
jpeg
png
section=capture_options
HDMI-A-1|1080x1920
DP-1|2560x1440
DP-2|2560x1440
region
/dev/video0|1920x1080@60hz|mjpeg
/dev/video0|1920x1080@30hz|mjpeg
/dev/video0|1920x1080@5hz|yuyv
/dev/video0|1280x960@60hz|mjpeg
/dev/video0|1280x960@30hz|mjpeg
/dev/video0|1280x960@7hz|yuyv
/dev/video0|1280x800@60hz|mjpeg
/dev/video0|1280x800@30hz|mjpeg
/dev/video0|1280x800@10hz|yuyv
/dev/video0|1280x720@60hz|mjpeg
/dev/video0|1280x720@30hz|mjpeg
/dev/video0|1280x720@10hz|yuyv
/dev/video0|1024x768@60hz|mjpeg
/dev/video0|1024x768@30hz|mjpeg
/dev/video0|1024x768@10hz|yuyv
/dev/video0|800x600@60hz|mjpeg
/dev/video0|800x600@30hz|mjpeg
/dev/video0|848x480@60hz|mjpeg
/dev/video0|848x480@30hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@60hz|mjpeg
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|yuyv
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x480@30hz|mjpeg
/dev/video0|640x360@60hz|mjpeg
/dev/video0|640x360@30hz|yuyv
/dev/video0|640x360@30hz|mjpeg
portal
gsr warning: your FFmpeg version is known to be buggy (it doesn't have working hybrid_fragmented movflags). If you experience stutter in the mp4 file then update your FFmpeg to at least version 8 or record to a mkv file
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/jfm3h3b4x2zpy2wl5n90wargydnr9w4y-gpu-screen-recorder-6.0.0/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[h264_nvenc @ 0x6454763bd200] ignoring invalid SAR: 0/0
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 61, damage fps: 61
gsr info: update fps: 60, damage fps: 60
/tmp/gsr600-ffmpeg_7.mp4
exit code: 124
```
