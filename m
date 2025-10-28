From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: avoid pkgsStatic
Date: Tue, 28 Oct 2025 20:20:42 +0000
Message-ID: <456530.rc2470927337@nixpkgs.nixlore.dev>
In-Reply-To: <456530.rc2470732203@nixpkgs.nixlore.dev>
References: <456530@nixpkgs.nixlore.dev> <456530.rc2470732203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456530#discussion_r2470927337
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
> @@ -58,17 +57,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ];
> +  buildInputs = [
> +    zstd
> +  ]
> +  ++ lib.optionals stdenv.cc.isClang [
> +    llvmPackages.openmp
> +    zlib
> +    bzip2

I tested: zlib and bzip2 are optional both with and without clang. The source repo doesn't look like these are vendored either, the configure output just says that these are not found and all is good.

Won't do anything here, though.
