From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Sun, 23 Nov 2025 13:53:02 +0000
Message-ID: <447752.rc2554095959@nixpkgs.nixlore.dev>
In-Reply-To: <447752.rc2553863615@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.rc2553863615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2554095959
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

Ah, via #419895 right? Then I guess this can continue sitting as a draft until that get merged, and I'll adjust this once that change has been made.
