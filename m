From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb-modeswitch: No longer contains systemd service
Date: Fri, 16 Jan 2026 11:27:03 +0000
Message-ID: <479790.c3759612696@nixpkgs.nixlore.dev>
In-Reply-To: <479790@nixpkgs.nixlore.dev>
References: <479790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479790#issuecomment-3759612696
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a broken usb wifi now. I believe the script run by udev is broken in the first place, even before the fact that the systemd service is missing. I.e.

```
# cat /etc/udev/rules.d/40-usb_modeswitch.rules | grep 1a2b
ATTR{idVendor}=="0bda", ATTR{idProduct}=="1a2b", RUN+="/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/%k'"
```

but

```
# sudo udevadm control --log-priority=debug
# journalctl -u systemd-udevd -f
# plug in the device
...
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: Running command "/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/3-2'"
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: Found callout binary: "/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch".
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: Starting '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/3-2''
Jan 16 13:24:43 hostname (udev-worker)[6786]: Successfully forked off '(spawn)' as PID 6790.
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/3-2''(err) '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch: line 65: readlink: command not found'
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/3-2''(err) '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch: line 66: basename: command not found'
Jan 16 13:24:43 hostname (udev-worker)[6786]: 3-2: '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch '/3-2''(err) '/nix/store/rj88ghx5v87blak6g0df4hhf41ki83v6-usb-modeswitch-2.6.2/lib/udev/usb_modeswitch: line 66: [: =: unary operator expected'
```
