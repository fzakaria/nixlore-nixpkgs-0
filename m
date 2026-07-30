From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.yaml_1_1: use remarshal v2
Date: Thu, 30 Jul 2026 17:42:17 +0000
Message-ID: <547212.rc3684960970@nixpkgs.nixlore.dev>
In-Reply-To: <547212.patch.278786b6b19f@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev> <547212.patch.278786b6b19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212#discussion_r3684960970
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

```suggestion
    remarshal --from json --to yaml-1.2 '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml
```

...Presuming that's how the flag goes. YAML 1.1 isn't necessary as of the most recent update, dashy supports 1.2 now.
