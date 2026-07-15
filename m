From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vnstat: add RFC-42 settings and NixOS test
Date: Wed, 15 Jul 2026 12:23:46 +0000
Message-ID: <514050.rc3587176652@nixpkgs.nixlore.dev>
In-Reply-To: <514050.rc3587055735@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev> <514050.rc3587055735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050#discussion_r3587176652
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

I don't have the daemon running, maybe that's the difference.

If the daemon creates a database directory for configured interfaces, maybe then `vnstat --interface` would be the more interesting test?

```
$ vnstat -i lo; echo $?
Error: Unable to open database directory "/var/lib/vnstat": No such file or directory
The vnStat daemon should have created this directory when started.
Check that it is configured and running. See also "man vnstatd".
1
