From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Thu, 14 May 2026 15:06:20 +0000
Message-ID: <516877.rc3242278727@nixpkgs.nixlore.dev>
In-Reply-To: <516877.patch.a0c3d4cd74ac@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.patch.a0c3d4cd74ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3242278727
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -486,11 +491,54 @@ lib.makeScope pkgs.newScope (
> [...]
> -              ];
> +              configureFlags =
> +                let
> +                  createGdImageVariable = format: "php_cv_lib_gd_gdImageCreateFrom${format}=yes";
> +                  gdImageVariableIfBuildInputs =
> +                    { gdLib, variableSuffix }@args:
> +                    let
> +                      hasSameLibName = lib: lib.name == gdLib.name;

I think `getName` is more appropriate here as it only checks the library's pname, no?

Or from a different angle, wouldn't it be better to use the libs from the buildINputs of `gdLib`? Otherwise you may end up with two different libpng in use when e.g. the one passed to `gd` is patched.
