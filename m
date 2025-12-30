From: "Jesin" <Jesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Tue, 30 Dec 2025 03:00:13 +0000
Message-ID: <475202.c3698167033@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3698167033
X-GitHub-Login: Jesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this with another Bluetooth headset, OpenMove by AfterShokz, and observed the same behavior (connecting successfully on addf7cf5f383a3101ecfba091b98d0a1263dc9b8 but crashing on c0b0e0fddf73fd517c3471e546c0df87a42d53f4). It looks like exactly the same assertion was hit this time as well:
```
[   41.648031] jesin-nixos01 kernel: input: OpenMove by AfterShokz (AVRCP) as /devices/virtual/input/input19
[   41.670896] jesin-nixos01 systemd-logind[798]: Watching system buttons on /dev/input/event14 (OpenMove by AfterShokz (AVRCP))
[   41.748400] jesin-nixos01 wireplumber[2110]: spa.bluez5.native: RFCOMM receive command but modem not available: AT+BTRH?
[   41.999299] jesin-nixos01 wireplumber[2110]: spa.bluez5.native: RFCOMM receive command but modem not available: AT+CSRSF=0,0,0,1,0,0,0
[   43.711460] jesin-nixos01 gsd-media-keys[1892]: **
[   43.711460] jesin-nixos01 gsd-media-keys[1892]: Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   43.711460] jesin-nixos01 gsd-media-keys[1892]: Bail out! Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   43.712863] jesin-nixos01 gnome-shell[1732]: **
[   43.712863] jesin-nixos01 gnome-shell[1732]: Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   43.712863] jesin-nixos01 gnome-shell[1732]: Bail out! Gvc:ERROR:../subprojects/gvc/gvc-mixer-stream.c:535:gvc_mixer_stream_get_port: code should not be reached
[   43.713343] jesin-nixos01 gnome-shell[1732]: == Stack trace for context 0x55fa8dcfcf80 ==
[   43.713343] jesin-nixos01 gnome-shell[1732]: #0   55fa8ddc6b08 i   resource:///org/gnome/shell/ui/init.js:21 (1e6b2d18f8d0 @ 48)
[   43.725682] jesin-nixos01 systemd-coredump[2375]: Process 1892 (.gsd-media-keys) of user 1000 terminated abnormally with signal 6/ABRT, processing...
[   43.729499] jesin-nixos01 systemd-coredump[2376]: Process 1732 (.gnome-shell-wr) of user 1000 terminated abnormally with signal 6/ABRT, processing...
```
