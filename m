From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: Fix t-printf test on some platforms, patch around failures on others
Date: Sat, 25 Jul 2026 19:32:23 +0000
Message-ID: <541793.rc3650875509@nixpkgs.nixlore.dev>
In-Reply-To: <541793.patch.5dbb5ece48b0@nixpkgs.nixlore.dev>
References: <541793@nixpkgs.nixlore.dev> <541793.patch.5dbb5ece48b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541793#discussion_r3650875509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
> @@ -58,7 +76,10 @@ stdenv.mkDerivation (
>      # If architecture-dependent MO files aren't available, they're generated
>      # during build, so we need gettext for cross-builds.
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
> -    nativeBuildInputs = [ gettext ];
> +    nativeBuildInputs = [
> +      autoreconfHook # HAVE_LONG_DOUBLE_WIDER patch changes configure.ac

Note: we do not need to remove that in the future, as it is general good to update the autoconf files.
