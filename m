From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 17:51:41 +0000
Message-ID: <453557.rc2649838814@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc2649837249@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc2649837249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649838814
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    systemdLibs
> +    libxcrypt
> +    libeconf
> +    libcap
> +  ]
> +  ++ lib.optional selinuxSupport libselinux;
> +
> +  env.NIX_CFLAGS_COMPILE = "-ffat-lto-objects";

Upstream has passing CI, i am not sure why the nix build fails to link without this. But the meson flag is nicer.
