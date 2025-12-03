From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: make BPF support optional
Date: Wed, 03 Dec 2025 14:30:25 +0000
Message-ID: <467296.r3535346136@nixpkgs.nixlore.dev>
In-Reply-To: <467296@nixpkgs.nixlore.dev>
References: <467296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467296#pullrequestreview-3535346136
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested on `x86_64-linux`, with `withBPF=true` and `withBPF=false`, after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/2d293cbfa5a793b4c50d17c05ef9e385b90edf6c):

- [x] The output of `v4l2-ctl --list-formats-ext -d /dev/video${NUMBER}` seems alright.
- [x] `dvbv5-zap --adapter=${ADAPTER} --channel=channels.dvbv5 --pat --output=/tmp/output.ts ${CHANNEL_NAME}` records some TV into the output file as expected (tested with dvb-t2 and dvb-s2).
- [x] `qv4l2` starts up and looks nice (I haven't tested any hardware access with this program).
- [x] `dtv-scan-tables` builds (it uses `${v4l-utils}/bin/dvb-format-convert` during the build).
- [x] `dvbv5-scan --get_frontend --nit ${dtv-scan-tables}/share/dvbv5/dvb-t/${SOME_TRANSPONDER_FILE}` finds a lot of dvb-t channels, as it should.
- [x] `mpv av://v4l2:/dev/video${NUMBER}` shows a webcam's video stream.
- [x] `mpv dvb://${CHANNEL}` works (tested with dvb-s).

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
