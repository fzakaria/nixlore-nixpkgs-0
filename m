From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/systems/platforms: Add ppc64; linux: Add 64-bit POWER settings, strip vmlinux kernels
Date: Sun, 23 Nov 2025 08:14:08 +0000
Message-ID: <447752.rc2553863615@nixpkgs.nixlore.dev>
In-Reply-To: <447752.patch.2a6945e55370@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev> <447752.patch.2a6945e55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752#discussion_r2553863615
X-GitHub-Login: K900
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

We want to get rid of these, not add more of these.
