From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.qemuGuest: Service doesn't start on x86-64 Proxmox VM
Date: Sun, 21 Dec 2025 11:36:55 +0000
Message-ID: <457687.c3678715386@nixpkgs.nixlore.dev>
In-Reply-To: <457687@nixpkgs.nixlore.dev>
References: <457687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457687#issuecomment-3678715386
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, I thought this was the issue at first, but after a closer look, this service is designed to auto-start via the [udev rule](https://github.com/NixOS/nixpkgs/blob/2b0d2b456e4e8452cf1c16d00118d145f31160f9/nixos/modules/virtualisation/qemu-guest-agent.nix#L28 ) that triggers on `/dev/virtio-ports/org.qemu.guest_agent.0` provided by the `virtio_console` kernel module.

This makes sense because if the device is not available, it would crash-loop and immediately hit the restart limit.

I am running NixOS as a guest in Proxmox and didn't realise the "QEMU Guest Agent" VM option is disabled by default. After a full power-off and restart to apply this option, the `qemu-guest-agent.service` started automatically as expected. :)
