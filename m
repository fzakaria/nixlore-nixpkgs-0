From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Wed, 15 Jul 2026 12:05:34 +0000
Message-ID: <514050.rc3587055735@nixpkgs.nixlore.dev>
In-Reply-To: <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3587055735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vnstat.nix b/nixos/tests/vnstat.nix
> @@ -0,0 +1,25 @@
> [...]
> +    start_all()
> +
> +    machine.wait_for_unit("vnstat.service")
> +
> +    machine.succeed("vnstat --iflist")
> +    machine.succeed("ip link add dummy0 type dummy")
> +    machine.succeed("ip link set dummy0 up")
> +    machine.wait_until_succeeds("vnstat --iflist | grep -F dummy0", timeout=10)

How does that exercise the configuration?

I see all my local interfaces with link speed in `nix run nixpkgs#vnstat -- --iflist`, too.
