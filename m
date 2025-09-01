From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Mon, 01 Sep 2025 17:06:20 +0000
Message-ID: <436468.rc2314365071@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2314365071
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

I see. If *that* is really a question, then yes :)

For me, this is pretty clear: I don't think a big-scale "everything is finalAttrs" migration makes sense, yet. But for packages where this can sensibly be used, it's entirely fine to do it. And everything that uses `finalAttrs.finalPackage` is by definition such a case. `finalAttrs.finalPackage` is *always* better then pulling in `<self>` via arguments.
