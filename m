From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 21 Oct 2025 16:36:55 +0000
Message-ID: <453305.rc2448983805@nixpkgs.nixlore.dev>
In-Reply-To: <453305.rc2447663911@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.rc2447663911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r2448983805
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

> The sum of LOC that we get with this abstraction is seemingly higher than if we would take a vsock_id: int | None as a parameter here and then did something like

Agreed.

The original problem I wanted to solve is that I had to pass `(Path, Path, int) | None` through a bunch of layers with `if x is not None` checks on every place I'll use this.

That being said, I think I ended up with a solution where the overhead is indeed not necessary anymore: ~~one `Path` doesn't need to be exposed anyways~~ [2] removing the ambiguity from the triple and the cleanup of VLans and machiens is done in the driver's context-manager, so I think we should use that vsocks as well[1].

Thanks for your input.

[1] That being said, allocating resources in `__init__` and dropping them in `__exit__` is kinda weird. I'd argue this should be pushed into `__enter__` then.
[2] Whoops, both paths should be exposed. And I think that's where a dataclass makes sense, passing around a triple makes it ambiguous which of the two paths is being used. But still, it makes sense to remove the abstraction and turn this into a dumb data-class in the driver module.
