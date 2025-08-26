From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 26 Aug 2025 12:12:49 +0000
Message-ID: <437073.rc2300799426@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2300799426
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -119,6 +128,10 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    services.traefik.staticConfigOptions.experimental.localPlugins = listToAttrs (
> +      map (plugin: nameValuePair plugin.pname { inherit (plugin) moduleName; }) cfg.plugins
> +    );

```suggestion
    services.traefik.staticConfigOptions = lib.mkIf (cfg.plugins != []) {
      experimental.localPlugins = listToAttrs (
        map (plugin: nameValuePair plugin.pname { inherit (plugin) moduleName; }) cfg.plugins
      );
    };
```

```
vm-test-run-traefik> traefik # [   16.134883] traefik[1013]: {"level":"error","error":"command traefik error: localPlugins cannot be a standalone element (type map[string]pl}
```
