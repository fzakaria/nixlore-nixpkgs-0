From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.26.3 -> 1.26.5
Date: Tue, 19 Aug 2025 19:52:08 +0000
Message-ID: <435046.c3202023539@nixpkgs.nixlore.dev>
In-Reply-To: <435046@nixpkgs.nixlore.dev>
References: <435046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435046#issuecomment-3202023539
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one I personally care about: [tracers: Fix deadlock in latency tracer](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/9254). It was causing my application to just hang (and I guess everyone using tracers). It was a blocker for me to upgrade to 25.05 as it was a notable regression. I can live with an overlay.

Highlight are from their release notes (1.26.5):
- Security fix for the H.266 video parser
- Fix regression for WAV files with acid chunks
- Fix high memory consumption caused by a text handling regression in uridecodebin3 and playbin3
- Fix panic on late GOP in fragmented MP4 muxer
- Closed caption conversion, rendering and muxing improvements
- Decklink video sink preroll frame rendering and clock drift handling fixes
- MPEG-TS demuxing and muxing fixes
- MP4 muxer fixes for creating very large files with faststart support
- New thread-sharing 1:N inter source and sink elements, and a ts-rtpdtmfsrc
- New speech synthesis element around ElevenLabs API
- RTP H.265 depayloader fixes and improvements, as well as TWCC and GCC congestion control fixes
- Seeking improvements in DASH client for streams with gaps
- WebRTC sink and source fixes and enhancements, including to LiveKit and WHIP signallers
- The macOS osxvideosink now posts navigation messages
- QtQML6GL video sink input event handling improvements
- Overhaul detection of hardware-accelerated video codecs on Android
- Video4Linux capture source fixes and support for BT.2100 PQ and 1:4:5:3 colorimetry
- Vulkan buffer upload and memory handling regression fixes

and (1.26.4):

- adaptivedemux2: Fixed reverse playback
- d3d12screencapture: Add support for monitor add/remove in device provider
- rtmp2src: various fixes to make it play back AWS medialive streams
- rtph265pay: add profile-id, tier-flag, and level-id to output rtp caps
- vp9parse: Fix handling of spatial SVC decoding
- vtenc: Fix negotiation failure with profile=main-422-10
- gtk4paintablesink: Add YCbCr memory texture formats and other improvements
- livekit: add room-timeout
- mp4mux: add TAI timestamp muxing support
- rtpbin2: fix various race conditions, plus other bug fixes and performance improvements
- threadshare: add a ts-rtpdtmfsrc element, implement run-time input switching in ts-intersrc
- webrtcsink: fix deadlock on error setting remote description and other fixes

I don't know what you consider urgent, there seem to be a security fix in h266 video parser, I don't how niche it still is
