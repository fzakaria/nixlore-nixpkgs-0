From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Sun, 24 Aug 2025 14:14:31 +0000
Message-ID: <436468.rc2296679493@nixpkgs.nixlore.dev>
In-Reply-To: <436468.patch.513698386816@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.patch.513698386816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2296679493
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

I'd argue that, even if the other tests are doing this effectively, we should *still* do it right here and use `finalAttrs.finalPackage`. Especially because there are separate variants of this test depending on `libwebpmuxSupport`. But I'd also say the same thing about the other PR.

It would technically be out of scope for this PR, but a welcome improvement, to override the other three packages in `passthru.tests` to be passed as `libwebp = finalAttrs.finalPackage`, too.
