From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: resolve modprobe through its store path
Date: Mon, 30 Nov 2026 20:39:44 +0000
Message-ID: <594853.rc4745190497@nixpkgs.nixlore.dev>
In-Reply-To: <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
References: <594853@nixpkgs.nixlore.dev> <594853.patch.b0638ce2287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594853#discussion_r4745190497
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/swraid-stage2.nix b/nixos/tests/swraid-stage2.nix
> @@ -0,0 +1,68 @@
> [...]
> +    machine.start()
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_for_file("/dev/sda")
> +    machine.wait_for_file("/dev/sdb")
> +
> +    machine.succeed(
> +        "mdadm --create /dev/md/stage2 --metadata=1.2 --level=1 "
> +        "--raid-devices=2 --name=stage2 --homehost=machine --run /dev/sda /dev/sdb"

```suggestion
        "--raid-devices=1 --force --name=stage2 --homehost=machine --run /dev/sda"
```
would only require one extra drive
