From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/network-interfaces: remove network-setup"
Date: Fri, 01 May 2026 00:59:43 +0000
Message-ID: <509378.c4357188712@nixpkgs.nixlore.dev>
In-Reply-To: <509378@nixpkgs.nixlore.dev>
References: <509378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509378#issuecomment-4357188712
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experimented a bit:

- A simple solution is to replace `wantedBy` with `upheldBy`. The behaviour is similar but systemd ensures `network-addresses-*.service` is running as long as `sys-subsystem-net-devices-*.device` is up. The problem is that you can't manually stop the service, if you do systemd [will immediately start it back](https://github.com/systemd/systemd/issues/35636).

- `udevadm trigger` doesn't work. Simulating a remove+add of the specific devices works, for example
  ```
  udevadm trigger -c remove /sys/class/net/eth1"
  udevadm trigger -c add /sys/class/net/eth1"
  ```
  Very hacky, though.

- udev rules with `ACTION="add", ENV{SYSTEMD_WANTS}=` work, but it's a bit clunkly to generate them.
