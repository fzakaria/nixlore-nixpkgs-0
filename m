From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msgpack: drop
Date: Mon, 15 Sep 2025 03:00:10 +0000
Message-ID: <443007.rc2347784114@nixpkgs.nixlore.dev>
In-Reply-To: <443007.rc2347773784@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev> <443007.rc2347773784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007#discussion_r2347784114
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmtf-cpp/package.nix b/pkgs/by-name/mm/mmtf-cpp/package.nix
> @@ -19,7 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [ cmake ];
>  
> -  buildInputs = [ msgpack ];
> +  propagatedBuildInputs = [ msgpack-cxx ];
> +
> +  # Fix the build with msgpack-cxx ≥ 6.0.
> +  #
> +  # Upstream is unmaintained and does plan to fix this; see

Wishful thinking.

Fixed.
