From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: build with cmake
Date: Wed, 26 Aug 2026 20:50:09 +0000
Message-ID: <556732.rc3866618734@nixpkgs.nixlore.dev>
In-Reply-To: <556732.rc3864228529@nixpkgs.nixlore.dev>
References: <556732@nixpkgs.nixlore.dev> <556732.rc3864228529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556732#discussion_r3866618734
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -26,53 +26,60 @@
> [...]
> +  ];
>  
> -    patchShebangs ./tools/splitconfig.py
> -    # Needed for autoreconfHook
> -    patchShebangs tools/*.py
> +  postInstall = ''
> +    # cmake somehow messes up that file so make it manually
> +    substitute $src/libpqxx.pc.in $out/lib/pkgconfig/libpqxx.pc \

ah, it cd's into the build directory
