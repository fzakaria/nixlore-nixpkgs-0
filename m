From: "jleeuwes" <jleeuwes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: correct some option defaults
Date: Thu, 11 Sep 2025 20:18:49 +0000
Message-ID: <441948.rc2342241901@nixpkgs.nixlore.dev>
In-Reply-To: <441948.patch.45193d5a8ce2@nixpkgs.nixlore.dev>
References: <441948@nixpkgs.nixlore.dev> <441948.patch.45193d5a8ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441948#discussion_r2342241901
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -253,7 +252,7 @@ in
>        # Make sure that the final value has all fields for sake of other modules
>        # referring to this. TODO make `lib.systems` itself use the module system.
>        apply = lib.systems.elaborate;
> -      defaultText = lib.literalExpression ''(import "''${nixos}/../lib").lib.systems.examples.aarch64-multiplatform'';
> +      defaultText = lib.literalExpression ''builtins.currentSystem'';

It's a bit more subtle. `localSystem` defaults to `system` and the `defaultText` of `system` says:

> Traditionally `builtins.currentSystem`, but unset when invoking NixOS through `lib.nixosSystem`.

Which is correct, as can be seen in `flake.nix` (sorry, I don't know how to link to a specific line of code like you did in your issue comment).

Also, if `system` is set, `localSystem` no longer defaults to `builtins.currentSystem`.

On one hand `system` seems sort-of-deprecated in favor of `localSystem`, so I wouldn't want to needlessly confuse the documentation of `localSystem` with talk about `system`. But I think `system` is still too 'normal' to pretend it doesn't exist. So maybe just tell it like it is and define `defaultText` as:

> `config.nixpkgs.system`

Or, if we want to save the documentation users an extra search:

> `config.nixpkgs.system`, which traditionally defaults to `builtins.currentSystem`, but is unset when invoking NixOS through `lib.nixosSystem`.
