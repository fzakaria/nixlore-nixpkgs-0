From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 13:39:33 +0000
Message-ID: <547171.rc3721035101@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3718971996@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3718971996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721035101
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
> @@ -0,0 +1,197 @@
> [...]
> +  options.vars.generators = lib.mkOption {
> +    type = lib.types.attrsOf (
> +      lib.types.submodule {
> +        options.age = {
> +          publicKeys = lib.mkOption {
> +            type = lib.types.listOf lib.types.str;
> +            # TODO: this will merge the lists, which is not what we want,
> +            # right? 🤔

I think it  should be possible to override the list entirely, without merging with the public keys listed in the overarching array. Is there a way to do this?
