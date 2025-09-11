From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: correct some option defaults
Date: Thu, 11 Sep 2025 12:24:02 +0000
Message-ID: <441948.rc2340578260@nixpkgs.nixlore.dev>
In-Reply-To: <441948.rc2339885268@nixpkgs.nixlore.dev>
References: <441948@nixpkgs.nixlore.dev> <441948.rc2339885268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441948#discussion_r2340578260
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

should be self-explanatory, it's a literal nix expression.
