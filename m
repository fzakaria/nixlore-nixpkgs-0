From: "jleeuwes" <jleeuwes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: correct some option defaults
Date: Fri, 12 Sep 2025 10:19:22 +0000
Message-ID: <441948.rc2343761043@nixpkgs.nixlore.dev>
In-Reply-To: <441948.rc2339885268@nixpkgs.nixlore.dev>
References: <441948@nixpkgs.nixlore.dev> <441948.rc2339885268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441948#discussion_r2343761043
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

Those two forms (one double quote on each side vs two single quotes on each side) are equivalent _in this case_. In general, there are differences in escaping, indenting, multiline behavior, see https://nix.dev/manual/nix/2.30/language/string-literals.html. Maybe it's a style convention in nixpkgs to pick this form here?
