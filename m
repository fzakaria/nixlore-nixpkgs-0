From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Tue, 01 Dec 2026 01:54:55 +0000
Message-ID: <591759.rc4748170798@nixpkgs.nixlore.dev>
In-Reply-To: <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4748170798
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
> @@ -0,0 +1,224 @@
> [...]
> +            "qemu-img",
> +            "create",
> +            "-f",
> +            "qcow2",
> +            target,
> +            f"{size}M",
> +        )
> +        await proc.wait()

You swallow failures here. Return and handle - or just raise here.
