From: "fmeef" <fmeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Tue, 04 Nov 2025 05:28:31 +0000
Message-ID: <457704.rc2488755494@nixpkgs.nixlore.dev>
In-Reply-To: <457704.rc2485538640@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev> <457704.rc2485538640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#discussion_r2488755494
X-GitHub-Login: fmeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -32,213 +32,223 @@
> [...]
> +      # python utilities are enabled
> +      python3.pkgs.wrapPython
>      ]
> -    ++ optionals enableExamples [
> -      ncurses
> -      ncurses.dev
> +    # Fix build on darwin-aarch64
> +    ++ optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ clang_20 ];

I removed it and made the suggested change of moving the check for `stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64` into the let in block above. Does this work now? thanks
