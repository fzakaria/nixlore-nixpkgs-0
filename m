From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 19:51:42 +0000
Message-ID: <515904.rc3184099020@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181837747@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181837747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3184099020
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +
> +    networking.nftables.enable = lib.mkIf (cfg.client.enable || cfg.router.enable) true;
> +
> +    # Patch rules before checking them as they would simply fail as both "tor"
> +    # and "squid" users aren't available during build.
> +    networking.nftables.preCheckRuleset = ''
> +      ${lib.getExe pkgs.gnused} -i 's/skuid tor/skuid 1/' ruleset.conf
> +      ${lib.getExe pkgs.gnused} -i 's/skuid squid/skuid 2/' ruleset.conf

Now it's --in-place instead of -i
