From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: fix build by pinning nodejs
Date: Tue, 13 Jan 2026 12:01:26 +0000
Message-ID: <479380.rc2686114960@nixpkgs.nixlore.dev>
In-Reply-To: <479380.rc2682742823@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev> <479380.rc2682742823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380#discussion_r2686114960
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -4,10 +4,11 @@
> [...]
>    fetchYarnDeps,
>  
> +  yarn,
>    yarnConfigHook,
>    yarnBuildHook,
>    yarnInstallHook,
> -  nodejs,
> +  nodejs_22,

Now that I think about this more, we can pin all plugins' node version to gancio's in another way.

Some package sets (like [yazi plugins](https://github.com/NixOS/nixpkgs/blob/90e9d593682ae89dd73409ea45e8319dff969e8e/pkgs/by-name/ya/yazi/plugins/default.nix)) are creating all elements directly from the filesystem. This makes it easier to add/remove plugins (thus avoiding conflicts) and can also be used to apply common changes across all plugins (update script, maintainers, metadata, ...). For example, in gancio's case we can do:

```nix
# pkgs/by-name/ga/gancio/plugins.nix
{
  lib,
  callPackage,
  gancio,
}:
let
  root = ./.;
  call = name: callPackage (root + "/${name}") { inherit (gancio) nodejs; };
in
lib.pipe root [
  builtins.readDir
  (lib.filterAttrs (_: type: type == "directory"))
  (builtins.mapAttrs (name: _: call name))
]
```

I can add this in a followup if you like the idea.
