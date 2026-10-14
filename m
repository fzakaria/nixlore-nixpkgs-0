From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 12:29:58 +0000
Message-ID: <573917.rc4270759272@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4267707468@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4267707468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4270759272
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
> @@ -54,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = [ lib.maintainers.eymeric ];
>      platforms = lib.platforms.all;
> -    pkgConfigModules = [ "lunasvg" ];

It's pretty common to have it in meta. Personally i just use `nix-locate` to find files like these, but it's also nice to have them listed in [`packages.json`](https://releases.nixos.org/nixpkgs/nixpkgs-26.11pre1088030.8edc0c72e3a3).
Perhaps use `inherit`? Overriding meta should not affect the derivation, so maybe `inherit` it into `meta` from `finalAttrs`?
