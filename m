From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flint: 3.4.0 -> 3.5.0
Date: Tue, 12 May 2026 18:21:10 +0000
Message-ID: <513976.rc3228796550@nixpkgs.nixlore.dev>
In-Reply-To: <513976.rc3224768948@nixpkgs.nixlore.dev>
References: <513976@nixpkgs.nixlore.dev> <513976.rc3224768948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513976#discussion_r3228796550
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

If the previous build failure is due to test failure, it seems to be happening randomly. I guess there may be some race conditions (https://github.com/unageek/graphest/pull/999#issuecomment-3368749884).
