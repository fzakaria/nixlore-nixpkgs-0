From: "dodomorandi" <dodomorandi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Thu, 14 May 2026 16:30:48 +0000
Message-ID: <516877.rc3242792088@nixpkgs.nixlore.dev>
In-Reply-To: <516877.rc3242278727@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.rc3242278727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3242792088
X-GitHub-Login: dodomorandi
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

> I think `getName` is more appropriate here as it only checks the library's pname, no?

You are surely right -- I am pretty a newbie in the nix ecosystem, I did not know about `lib.getName` and it looks the right thing to use.

> Or from a different angle, wouldn't it be better to use the libs from the buildINputs of gdLib? Otherwise you may end up with two different libpng in use when e.g. the one passed to gd is patched.

I am not sure I am understanding your point, sorry. Let's explain the idea: I want to check if `gd.buildInputs` contain a certain library (let's say `libwebp`), and only in that case I am going to add `php_cv_lib_gd_gdImageCreateFromWebp=yes` to the `configureFlags`. No added library to `buildInputs` to `gd` or other. In theory it could break if the `gd.buildInputs` is overridden with, for instance, `myLibwebp` that is a customized `libwebp`. But that's a bit harder to support, maybe trying to perform some kind of check using `pkg-config`.

Did I address your doubts? Feel free to suggest me how to improve the code!
