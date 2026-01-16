From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_10.vmr: fix eval for non-gnu linux
Date: Fri, 16 Jan 2026 22:11:12 +0000
Message-ID: <480143.rc2700133623@nixpkgs.nixlore.dev>
In-Reply-To: <480143.rc2699348510@nixpkgs.nixlore.dev>
References: <480143@nixpkgs.nixlore.dev> <480143.rc2699348510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480143#discussion_r2700133623
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -384,7 +384,9 @@ stdenv.mkDerivation {
>  
>    # https://github.com/NixOS/nixpkgs/issues/38991
>    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> -  LOCALE_ARCHIVE = lib.optionalString isLinux "${glibcLocales}/lib/locale/locale-archive";
> +  LOCALE_ARCHIVE = lib.optionalString (
> +    isLinux && stdenv.hostPlatform.isGnu

unfortunately `lib.meta.availableOn pkgsMusl.stdenv.hostPlatform pkgsMusl.glibcLocales` returns //true//, because `glibcLocales` is set to `null` for non-gnu & `availableOn` returns true for null 🥴

i've updated the conditional to `glibcLocales != null`. i'll check into making the package work with `availableOn` later / in another PR if it looks doable.
