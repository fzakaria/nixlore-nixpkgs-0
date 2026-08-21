From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Fri, 21 Aug 2026 20:22:13 +0000
Message-ID: <552640.rc3833430127@nixpkgs.nixlore.dev>
In-Reply-To: <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev> <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#discussion_r3833430127
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -873,7 +882,14 @@ let
>              };
>            in
>            (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests)
> -          // (builtins.listToAttrs (map mkImageRule cfg.images))
> +          // (lib.optionalAttrs (cfg.images != [ ]) {
> +            ${imageDir} = {
> +              "d".argument = "";
> +            };

tmpfiles creates missing parent directories implicitly

```suggestion
```
