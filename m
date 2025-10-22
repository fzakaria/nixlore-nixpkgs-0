From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Wed, 22 Oct 2025 10:35:57 +0000
Message-ID: <453305.rc2451560368@nixpkgs.nixlore.dev>
In-Reply-To: <453305.rc2447663911@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.rc2447663911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r2451560368
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -147,6 +150,8 @@ def cmd(
>          if not allow_reboot:
>              qemu_opts += " -no-reboot"
>  
> +        qemu_opts += vhost_vsock.qemu_args

I changed the approach a little bit. As documented in the last commit, there are two new classes:

* `VsockPair` which contains three properties. The goal here is to not use triples for a host-path/guest-path/guest-cid since having two times `Path` in it has the potential of mixing up things.
* `VsockDeviceVsock` abstracts away the creation of the socket pairs and the start of the process itself. I think that's not necessarily a detail, the driver should take care about (similar to e.g. starting up VLANs). This isn't its own context-manager anymore, it uses the context-manager rom the driver, like everything else which seems much cleaner.
* The QEMU stuff is part of StartCommand, as suggested. That wayh, we only have to pass `guest_path` to the machine (and start command), nothing else which makes another part of the abstraction go away.
* I noticed it's trivial now to write a test to make sure the ssh backdoor works, so we have a test now :)
