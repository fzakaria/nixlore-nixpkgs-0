From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Wed, 15 Jul 2026 12:21:14 +0000
Message-ID: <514050.rc3587160415@nixpkgs.nixlore.dev>
In-Reply-To: <514050.rc3587055735@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.rc3587055735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3587160415
X-GitHub-Login: hmenke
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

Do you also see interfaces that are added after the `vnstat` daemon has already been running? I had to add `AlwaysAddNewInterfaces = 1` to my config for this to work.
