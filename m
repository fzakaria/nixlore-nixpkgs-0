From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Apply patch to fix endianess detection
Date: Sun, 07 Sep 2025 09:24:37 +0000
Message-ID: <437668.rc2328592522@nixpkgs.nixlore.dev>
In-Reply-To: <437668.patch.f25d8cd3288c@nixpkgs.nixlore.dev>
References: <437668@nixpkgs.nixlore.dev> <437668.patch.f25d8cd3288c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437668#discussion_r2328592522
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -175,32 +175,38 @@ stdenv.mkDerivation {
> [...]
> +        # fix sys/cdefs.h is deprecated
> +        "-Wno-error=cpp"
> +      ]
> +    );
> +  }
> +  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
> +    CONFIG_BIG_ENDIAN =
> +      if (stdenv.hostPlatform.parsed.cpu.significantByte.name) == "bigEndian" then "y" else "n";

We have `stdenv.hostPlatform.isBigEndian`.
