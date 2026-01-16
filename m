From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_10.vmr: fix eval for non-gnu linux
Date: Fri, 16 Jan 2026 17:23:03 +0000
Message-ID: <480143.rc2699348510@nixpkgs.nixlore.dev>
In-Reply-To: <480143.patch.aa1419b760a8@nixpkgs.nixlore.dev>
References: <480143@nixpkgs.nixlore.dev> <480143.patch.aa1419b760a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480143#discussion_r2699348510
X-GitHub-Login: corngood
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

Perhaps we should just check for null or use `lib.availableOn`?
