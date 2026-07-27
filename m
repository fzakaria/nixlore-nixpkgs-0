From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 01:07:34 +0000
Message-ID: <546126.rc3653878437@nixpkgs.nixlore.dev>
In-Reply-To: <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3653878437
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -187,6 +205,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        };
> +    }
> +    // lib.optionalAttrs (!minimal) {
> +      # Poppler will skip tests if GTK3 is not detected, but this masks issues that downstream
> +      # packages catch and confusing results where test seem to pass in nixpkgs but not outside
> +      # of them
> +      glib = finalAttrs.finalPackage.overrideAttrs (old: {
> +        pname = "${old.name}-tests";

```
$ nix build --file . poppler.passthru.tests.glib -L
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at /Users/ihrachyshka/src/nixpkgs/lib/strings.nix:2911:5:
         2910|     # First detect the common case of already valid strings, to speed those up
         2911|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2912|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /Users/ihrachyshka/src/nixpkgs/lib/strings.nix:2911:35:
         2910|     # First detect the common case of already valid strings, to speed those up
         2911|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2912|       unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'name' missing
       at /Users/ihrachyshka/src/nixpkgs/pkgs/development/libraries/poppler/default.nix:214:20:
          213|       glib = finalAttrs.finalPackage.overrideAttrs (old: {
          214|         pname = "${old.name}-tests";
             |                    ^
          215|         buildInputs = old.buildInputs ++ [ gtk3 ];
       Did you mean pname?
```
