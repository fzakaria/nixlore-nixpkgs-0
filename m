From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: refactor, move to pkgs/by-name
Date: Wed, 02 Sep 2026 09:54:39 +0000
Message-ID: <557625.rc3912885255@nixpkgs.nixlore.dev>
In-Reply-To: <557625.patch.f2cee69a5687@nixpkgs.nixlore.dev>
References: <557625@nixpkgs.nixlore.dev> <557625.patch.f2cee69a5687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557625#discussion_r3912885255
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
> @@ -13,93 +13,102 @@
> [...]
> -      ...
> -    }@attrs:
> -    let
> -      attrs' = removeAttrs attrs [
> -        "version"
> -        "hash"
> -        "vendorHash"
> +  package = buildGoModule rec {

there is a bit of complexity that could be removed by using the `buildGoModule (finalAttrs: ...)` form. it would remove the outer let binding, rec keyword and pluggable indirection. not a blocker.
