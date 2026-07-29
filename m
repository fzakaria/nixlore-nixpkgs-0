From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:18:46 +0000
Message-ID: <543303.rc3674117763@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673381366@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673381366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674117763
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !config.networking.firewall.enable;

it's hard, sorta, bc `networking.firewall` is iptables weird generator
this is why `libbpfilter` options are introduced
