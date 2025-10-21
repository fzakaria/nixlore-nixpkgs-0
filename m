From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Tue, 21 Oct 2025 10:43:37 +0000
Message-ID: <453305.rc2447663911@nixpkgs.nixlore.dev>
In-Reply-To: <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.patch.1987c483d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r2447663911
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -147,6 +150,8 @@ def cmd(
>          if not allow_reboot:
>              qemu_opts += " -no-reboot"
>  
> +        qemu_opts += vhost_vsock.qemu_args

The `StartCommand` class is already extremely educated about qemu specific things.
The `VHostVsock` class encapsulates very qemu specific concerns.

The sum of LOC that we get with this abstraction is seemingly higher than if we would take a `vsock_id: int | None` as a parameter here and then did something like

```python
if vsock_id is not None:
  qemu_opts += "--vsock-foo-bar-{vsock_id}"
```

At the same time this additional abstration doesn't buy us much and qualifies as [shallow module or "classitis"](https://galowicz.de/2022/12/05/book-review-a-philosophy-of-software-design/).

Especially looking at the future where we might have different backends for the Machine class, it might not be helpful to scatter qemu concerns more.

I suggest to remove the `VHostVsock` class and use the simpler approach. (Respectfully, assuming i did not miss any concerns while i was reading the code)
