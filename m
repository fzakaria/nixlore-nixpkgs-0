From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Sun, 06 Dec 2026 23:57:06 +0000
Message-ID: <591759.rc4819557253@nixpkgs.nixlore.dev>
In-Reply-To: <591759.rc4748135584@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.rc4748135584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4819557253
X-GitHub-Login: booxter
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

`ty` defaults to "reachable branches". Which is probably silly for us, we should test all branches. I will send a patch.
