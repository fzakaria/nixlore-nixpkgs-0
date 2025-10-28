From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: avoid pkgsStatic
Date: Tue, 28 Oct 2025 19:01:46 +0000
Message-ID: <456530.rc2470732203@nixpkgs.nixlore.dev>
In-Reply-To: <456530.patch.580d05f24ca3@nixpkgs.nixlore.dev>
References: <456530@nixpkgs.nixlore.dev> <456530.patch.580d05f24ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456530#discussion_r2470732203
X-GitHub-Login: emilazy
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

(FWIW, I doubt these are only required on Clang – more likely it falls back to vendored versions and it just so happens that Clang is exposing build failures in older vendored versions of these?

Not a blocker, of course, since it’s pre‐existing.)
