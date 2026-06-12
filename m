From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: init at 4.7.7-unstable-2026-06-11
Date: Fri, 12 Jun 2026 19:17:22 +0000
Message-ID: <530804.rc3405702427@nixpkgs.nixlore.dev>
In-Reply-To: <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev> <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804#discussion_r3405702427
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    repo = "noctalia";
> +    rev = "7421f80b041e81d6e202a25ade6bfc59d716dd43";
> +    hash = "sha256-H+uwJBulU/0Qt+BGUvlyrTPgcdOfojSalklpEuKKD2c=";
> +  };
> +
> +  postPatch = ''
> +    # Remove -march=native and -mtune=native for reproducible builds
> +    sed -i "s/'-march=native', '-mtune=native',//" meson.build

This should be `substituteInPlace` probably
