From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Sun, 14 Jun 2026 16:46:54 +0000
Message-ID: <516877.rc3409888123@nixpkgs.nixlore.dev>
In-Reply-To: <516877.rc3242278727@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.rc3242278727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3409888123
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

> No added library to buildInputs to gd or other. In theory it could break if the gd.buildInputs is overridden with, for instance, myLibwebp that is a customized libwebp. But that's a bit harder to support, maybe trying to perform some kind of check using pkg-config.

This is exactly the case I was hinting at.

I think a simple thing to do here would be to `assert lib.assertMsg (builtins.elem libpng gdlib.buildInputs) "some error msg";` somewhere in there. Or you do `lib.findFirst (x: getName x == getName libpng) null gd.buildInputs` to use the build input directly from gd (you're already iterating over this anyways via `any`, with this change you'd use the actual package rather than only comparing names).

Does that make sense?
