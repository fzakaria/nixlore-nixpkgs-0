From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 13:16:37 +0000
Message-ID: <435345.rc2291036369@nixpkgs.nixlore.dev>
In-Reply-To: <435345.rc2290565560@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.rc2290565560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2291036369
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +    teams = [ teams.golang ];
> +    platforms = platforms.darwin ++ platforms.linux ++ platforms.wasi ++ platforms.freebsd;
> +    badPlatforms = [
> +      # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
> +      # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
> +      # https://github.com/golang/go/issues/19074 - Dropped support for big-endian POWER < 8, with community pushback
> +      # https://github.com/golang/go/issues/73349 - upstream will not accept submissions to fix this
> +      "powerpc64-linux"

yeah, I'm not concerned about building any versions earlier than what we support.
