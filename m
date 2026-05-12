From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flint: 3.4.0 -> 3.5.0
Date: Tue, 12 May 2026 08:12:15 +0000
Message-ID: <513976.rc3224768948@nixpkgs.nixlore.dev>
In-Reply-To: <513976@nixpkgs.nixlore.dev>
References: <513976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513976#discussion_r3224768948
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -131,9 +132,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    };
> +    flintStatic =
> +      (pkgsStatic.flint.override {
> +        withBlas = true; # Some functions used by Graphest require BLAS
> +      }).overrideAttrs
> +        (
> +          finalAttrs: previousAttrs: {
> +            version = "3.4.0";

Add a comment to brief explain why pinning the version.
