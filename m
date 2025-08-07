From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rextendr: fix missing cargo
Date: Thu, 07 Aug 2025 23:33:59 +0000
Message-ID: <430012.rc2261642898@nixpkgs.nixlore.dev>
In-Reply-To: <430012.patch.81071c739650@nixpkgs.nixlore.dev>
References: <430012@nixpkgs.nixlore.dev> <430012.patch.81071c739650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430012#discussion_r2261642898
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2200,6 +2200,17 @@ let
> [...]
> +    # Append cargo path to path variable
> +    # This will provide cargo in case it's not set by the user
> +    rextendr = old.rextendr.overrideAttrs (attrs: {
> +      postPatch = ''
> +        substituteInPlace R/zzz.R --replace-fail \
> +          ".onLoad <- function(...) {" \
> +          ".onLoad <- function(...) {
> +           Sys.setenv(PATH = paste0(Sys.getenv(\"PATH\"), \":${lib.getBin pkgs.cargo}/bin\"))"

```suggestion
          '.onLoad <- function(...) {
           Sys.setenv(PATH = paste0(Sys.getenv("PATH"), ":${lib.getBin pkgs.cargo}/bin"))'
```
