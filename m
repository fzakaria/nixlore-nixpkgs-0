From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 10:47:38 +0000
Message-ID: <543303.rc3673431083@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673431083
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      description = ''
> +        Whether to enable bpfilter and use bpfilter based firewall.
> +        bpfilter is a eBPF program designed to replace both nftables
> +        and legacy iptables firewall frameworks.
> +      '';
> +    };
> +
> +    ruleset = lib.mkOption {

It would be pretty neat if these rules could be expressed through nix datatypes and generated similarly to how `chains` are being done now. I suppose that ordering the rules, and ensuring they have a sane order when combined via module merging can be a bit of a challenge, could possible have rules be a `listOf submodule` and rely on `mkBefore`/`mkAfter`, or alternatively have users explicitly number them.

Figuring out all possible syntax and writing a generator is likely a lot of work though, so feel free to ignore.
