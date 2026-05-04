From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 11:44:03 +0000
Message-ID: <515904.rc3181267903@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177411716@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177411716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3181267903
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +      config.networking.tor.client.enable || config.networking.tor.router.enable
> +    ) true;
> +
> +    # Patch rules before checking them as they would simply fail as both "tor"
> +    # and "squid" users aren't available during build.
> +    networking.nftables.preCheckRuleset = ''
> +      sed -i 's/skuid tor/skuid 1/' ruleset.conf
> +      sed -i 's/skuid squid/skuid 2/' ruleset.conf

In the example of preCheckRuleset they simply reference "sed", but I used lib.getExe anyway
