From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: stop blackholing `vde_switch` stderr
Date: Wed, 03 Dec 2025 09:31:33 +0000
Message-ID: <467248.rc2584322916@nixpkgs.nixlore.dev>
In-Reply-To: <467248.patch.2a50c1a69345@nixpkgs.nixlore.dev>
References: <467248@nixpkgs.nixlore.dev> <467248.patch.2a50c1a69345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467248#discussion_r2584322916
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
> @@ -33,33 +64,62 @@ def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
> [...]
>          assert self.process.stdout is not None
> -        self.process.stdout.readline()
> -        if not (self.socket_dir / "ctl").exists():
> -            self.logger.error("cannot start vde_switch")
> +        for line in readline_with_timeout(
> +            self.process.stdout, timeout=dt.timedelta(seconds=5)
> +        ):
> +            if line == "1000 Success\n":

This is only a nitpick but i find `"1000 Success" in line` slighty more appropriate and robust.
