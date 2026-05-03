From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 13:02:59 +0000
Message-ID: <515904.rc3178148593@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177420402@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177420402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3178148593
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/tor.nix b/nixos/tests/networking/tor.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    router.wait_for_unit("tor.service")
> +    router.succeed("nft list ruleset | grep tor_nat_prerouting")
> +    router.succeed("nft list ruleset | grep tor_filter_forward")
> +    router.succeed("ss -tlpn | grep -F '0.0.0.0:9040'")
> +    router.succeed("ss -ulpn | grep -F '0.0.0.0:9053'")
> +    router.succeed("cat /proc/sys/net/ipv4/ip_forward | grep 1")
> +  '';

There would be a log of Tor saying it's unable to establish circuits I guess. Should be equivalent to check if it's simply present in the system. I'll check this btw.
