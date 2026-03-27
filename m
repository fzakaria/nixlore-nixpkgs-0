From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 09:04:23 +0000
Message-ID: <503858.rc2999789877@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc2999696536@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc2999696536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r2999789877
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,95 @@
> [...]
> +let
> +  secretA = pkgs.writeText "secretA" "AAAAA";
> +
> +  tests = {
> +    simple = {
> +      generator = lib.generators.toKeyValue {
> +        mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
> +          mkValueString =

This function produces just a pair of `name=value`, more like an INI file.
