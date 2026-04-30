From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Thu, 30 Apr 2026 13:01:09 +0000
Message-ID: <514050.rc3168085527@nixpkgs.nixlore.dev>
In-Reply-To: <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.patch.4b1a16ac0bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3168085527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vnstat.nix b/nixos/tests/vnstat.nix
> @@ -0,0 +1,33 @@
> [...]
> +    machine.wait_until_succeeds("test -s /var/lib/vnstat/vnstat.db", timeout=10)
> +    machine.succeed("grep -Fx 'AlwaysAddNewInterfaces=1' /etc/vnstat.conf")
> +
> +    machine.succeed("vnstat --dbdir /var/lib/vnstat --iflist")
> +
> +    machine.succeed("ip link add dummy0 type dummy")
> +    machine.succeed("ip link set dummy0 up")
> +    machine.wait_until_succeeds("vnstat --dbdir /var/lib/vnstat --iflist | grep -F dummy0", timeout=10)

Here we test functionality, that is good! We want to test that!
