From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:16:20 +0000
Message-ID: <543303.rc3674096785@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673201251@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673201251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674096785
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +          !(
> +            (cfg.translations.nftablesFile != null || cfg.translations.iptablesFile != null)
> +            && (cfg.ruleset != null || cfg.chains != { })
> +          );
> +        message = "You cannot mix compatibility files (nftablesFile/iptablesFile) with native bpfilter configurations (ruleset/chains)!";
> +      }
> +      {
> +        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.1";

https://kernelnewbies.org/Linux_6.1 well
