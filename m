From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.yaml_1_1: use remarshal v2
Date: Thu, 30 Jul 2026 18:55:32 +0000
Message-ID: <547212.rc3685442396@nixpkgs.nixlore.dev>
In-Reply-To: <547212.rc3684960970@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev> <547212.rc3684960970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212#discussion_r3685442396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
>    preBuild = lib.optional (settings != { }) ''
>      echo "Writing settings override..."
> -    json2yaml '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml
> +    remarshal --from json --to yaml-1.1 '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml

The NixOS test fails with

> AssertionError: unexpected reply from Dashy, expected: '%YAML 1.1

if I use `--to yaml-1.2`.
