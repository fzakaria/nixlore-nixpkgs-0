From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-setup [v2]
Date: Tue, 17 Nov 2026 02:47:10 +0000
Message-ID: <515773.c6936451428@nixpkgs.nixlore.dev>
In-Reply-To: <515773@nixpkgs.nixlore.dev>
References: <515773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515773#issuecomment-6936451428
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I found that with this change, `systemctl isolate multi-user.target` takes scripted-networking machines offline (thus new behaviour in NixOS 26.05 that wasn't in 25.11).

That got me by surprise, because I used `systemctl isolate multi-user.target` as a fix for

* https://github.com/NixOS/nixops/issues/1063

(My workaround for now is to use `systemctl start multi-user.target` instead, but we might still want to consider the below which might be better because it wouldn't make servers unreachable when users accidentally run `isolate` as they may have been used to.)

## Mechanism

* Since `network-addresses-<iface>.service` is now only started via udev / the device unit, it is outside `multi-user.target`'s dependency tree (unless something pulls in `network-online.target`).
* Thus `isolate` stops it and its `ExecStop` deletes the addresses and default route.

## Suggestion

I think setting `unitConfig.IgnoreOnIsolate = true` on these units fixes it without bringing back the boot hang for missing interfaces (#154737), similar to how systemd itself marks `systemd-fsck@.service` and device units.

Would you agree that's conceptually sane / desirable?
