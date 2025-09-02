From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Tue, 02 Sep 2025 13:31:07 +0000
Message-ID: <436468.rc2316107804@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2316107804
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

I've been writing `finalAttrs.version` for simplicity so I don't need `rec`, but if `rec` is preferable for that, we can do both: `finalAttrs.finalPackage` and `rec`'s simple `version` reference.
Subjectively `let` is nicer than `rec`, but let's get it correct first.
