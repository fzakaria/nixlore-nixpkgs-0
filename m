From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.yaml_1_1: use remarshal v2
Date: Thu, 30 Jul 2026 18:52:36 +0000
Message-ID: <547212.rc3685423829@nixpkgs.nixlore.dev>
In-Reply-To: <547212.rc3684960970@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev> <547212.rc3684960970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212#discussion_r3685423829
X-GitHub-Login: TheRealGramdalf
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

It may also be possible to simply use JSON now, dropping `remarshal` entirely. The release notes mention keeping support for certain YAML features though, so the parser may not be compatible - it didn't work back when this was initially packaged (it would build fine, but the dashboard wouldn't load properly in the browser), hence the need for yaml.
