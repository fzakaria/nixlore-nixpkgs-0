From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 17 Aug 2026 11:16:36 +0000
Message-ID: <538226.rc3795866446@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r3795866446
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    ninja
> +    pkg-config
> +    bun
> +    nodejs
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISTRO_NIX" true)

Still have weird feelings on this, it's not a dealbreaker, but conceptually it's _weird_ - Nix should not be generally doing _special things_. Looking at the upstream cmake config, it's mostly just picking system versions of libraries and prebuilt JS bits? Those probably deserve separate CMake options, like `-DSYSTEM_WHATEVER=1`. Something to bring up with upstream, I guess.
