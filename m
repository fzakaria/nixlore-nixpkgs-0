From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:24:14 +0000
Message-ID: <543303.rc3674160496@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673574097@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673574097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674160496
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      {
> +        assertion = !config.networking.nftables.enable;
> +        message = "To use `networking.bpfilter`, you must explicitly set `networking.nftables.enable = false;` to prevent eBPF hook conflicts.";
> +      }
> +      {
> +        assertion = !(cfg.ruleset != null && cfg.chains != { });
> +        message = "You cannot configure both `networking.bpfilter.ruleset` and `networking.bpfilter.chains` at the same time!";
> +      }

i'm afraid it's better left like this, bc in my test passing raw data could not provide enough isolation, and it's a firewall we are speaking about
maybe it's on my end :D
