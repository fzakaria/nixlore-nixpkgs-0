From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Sun, 18 Jan 2026 18:57:15 +0000
Message-ID: <447752.rc2702643624@nixpkgs.nixlore.dev>
In-Reply-To: <447752.r3675666162@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.r3675666162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2702643624
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -512,6 +512,12 @@ lib.makeOverridable (
> [...]
>          '';
>  
> +        preFixup = ''
> +          if [ -z "''${dontStrip-}" -a -e $out/vmlinux ]; then
> +            strip -v -S -p $out/vmlinux
> +          fi
> +        '';
> +

You probably wondered why you had to do this twice. https://github.com/NixOS/nixpkgs/pull/481385 should fix that.
