From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 17:42:46 +0000
Message-ID: <503858.rc3112578613@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112578613
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  generatorEqual = lib.generators.toKeyValue {
> +    mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
> +      mkValueString =
> +        v:
> +        if builtins.isString v then
> +          ''"${v}"''
> +        else if true == v then

i'd be more used to reading `v == true`, tho given the logic seems similar for false, maybe the two could be handled in one go based on some 'is boolean' check as well?
