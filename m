From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.redatamx: fix build, set unfree
Date: Thu, 16 Jul 2026 00:05:29 +0000
Message-ID: <542296.rc3591580451@nixpkgs.nixlore.dev>
In-Reply-To: <542296.patch.fe61be702fb3@nixpkgs.nixlore.dev>
References: <542296@nixpkgs.nixlore.dev> <542296.patch.fe61be702fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542296#discussion_r3591580451
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2863,19 +2863,50 @@ let
> [...]
> +          redatam-core = finalAttrs.passthru.redatam-core-per-system.${stdenv.hostPlatform.system};
> +        };
> +
> +        # upstream is checking for the wrong filename, so it tries and fails to download redatam-core
> +        # even if it's already installed to the target location, so let's just disable the check
> +        postPatch = ''
> +          substituteInPlace configure \
> +            --replace-fail '[ ! -e inst/redengine/$engine_file ]' 'false'

Pedantic: do we violate their license by doing this?
