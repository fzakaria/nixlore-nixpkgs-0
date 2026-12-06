From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Sun, 06 Dec 2026 22:11:52 +0000
Message-ID: <591759.rc4819120963@nixpkgs.nixlore.dev>
In-Reply-To: <591759.rc4748135584@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.rc4748135584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4819120963
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
> @@ -0,0 +1,224 @@
> [...]
> +            "-n",
> +            "kern.hv_support",
> +            text=True,
> +            stdout=subprocess.PIPE,
> +            stderr=subprocess.DEVNULL,
> +        )
> +        exitcode = await proc.wait()
> +        if exitcode == 0 and await proc.stdout.read().strip() == "1":

I... am pretty surprised that `ty` didn't yell at me.

What did you run this against?
