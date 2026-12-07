From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Mon, 07 Dec 2026 11:20:02 +0000
Message-ID: <591759.rc4824529785@nixpkgs.nixlore.dev>
In-Reply-To: <591759.rc4748112156@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.rc4748112156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4824529785
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
> @@ -0,0 +1,224 @@
> [...]
> +                "forceAccel is enabled but /dev/kvm is not accessible (permission denied)."
> +            )
> +            fatal_error(
> +                "Check that the nix build user is in the 'kvm' group or that /dev/kvm has the correct permissions."
> +            )
> +    elif platform == "darwin":
> +        proc = await asyncio.create_subprocess_exec(
> +            "sysctl",

The whole idea is to leave this in a better place than before, so I decided to do this anyways :)
