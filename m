From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: fix cross-compilation
Date: Fri, 01 Aug 2025 14:00:37 +0000
Message-ID: <429900.r3079361531@nixpkgs.nixlore.dev>
In-Reply-To: <429900@nixpkgs.nixlore.dev>
References: <429900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429900#pullrequestreview-3079361531
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Some tests on `x86_64-linux`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/94def634a20494ee057c76998843c015909d6311)

- [x] The output of `v4l2-ctl --list-formats-ext -d /dev/video${NUMBER}` seems alright.
- [x] `dvbv5-zap --adapter=${ADAPTER} --channel=channels.dvbv5 --pat --output=/tmp/output.ts ${CHANNEL_NAME}` records some TV into the output file as expected (tested with dvb-t2 and dvb-s2).
- [x] `qv4l2` starts up and looks nice (I haven't tested any hardware access with this program).
- [x] `dtv-scan-tables` builds (it uses `${v4l-utils}/bin/dvb-format-convert` during the build).
- [x] `dvbv5-scan --get_frontend --nit ${dtv-scan-tables}/share/dvbv5/dvb-t/${SOME_TRANSPONDER_FILE}` finds a lot of dvb-t channels, as it should.
- [x] `mpv av://v4l2:/dev/video${NUMBER}` shows a webcam's video stream.
- [x] I'm regularly using something like `ffmpeg -f v4l2 -framerate 30 -video_size 1280x720 -input_format mjpeg -i /dev/video${NUMBER} -vf 'scale=4*iw:-1,crop=1280:720,format=yuv420p' -f v4l2 /dev/video${NUMBER_LOOPBACK}` to zoom my webcam's picture and feed it into a v4l2-loopback device. This still works.
- [x] `mpv dvb://${CHANNEL}` works (tested with dvb-s).

I can't judge the cross-compiling mechanism; superficially it looks alright to me.

Dear @avnik: Thanks for your contribution.  Would you like to join me as a maintainer of this package?  You seem to know a lot about its build process ... likely more than I do.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
