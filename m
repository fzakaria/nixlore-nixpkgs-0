From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Wed, 07 Jan 2026 11:33:07 +0000
Message-ID: <447752.rc2668084132@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2553863615@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2553863615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2668084132
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -42,6 +46,26 @@ rec {
> [...]
> +    linux-kernel = {
> +      name = "powerpc64";
> +
> +      baseConfig = "ppc64_defconfig";
> +      target = "vmlinux";
> +      autoModules = true;
> +      # avoid driver/FS trouble arising from unusual page size
> +      extraConfig = ''

Tested now, builds on POWER (after fixing GCC15 fallout in other places). Cross dies on #476822, so cannot be tested that way.
