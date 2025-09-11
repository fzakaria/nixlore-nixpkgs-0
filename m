From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: correct some option defaults
Date: Thu, 11 Sep 2025 21:12:54 +0000
Message-ID: <441948.rc2342353413@nixpkgs.nixlore.dev>
In-Reply-To: <441948.rc2342241901@nixpkgs.nixlore.dev>
References: <441948@nixpkgs.nixlore.dev> <441948.rc2342241901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441948#discussion_r2342353413
X-GitHub-Login: eclairevoyant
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

Thanks for pointing it out, fixed.

NB:

> On one hand `system` seems sort-of-deprecated in favor of `localSystem`

It's deprecated in favour of `hostPlatform`/`buildPlatform`, a distinction that better matches the build/host/target concept compared to `localSystem`/`crossSystem`, and must be explicitly set.
