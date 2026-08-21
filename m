From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Fri, 21 Aug 2026 18:55:28 +0000
Message-ID: <552640.rc3832876697@nixpkgs.nixlore.dev>
In-Reply-To: <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev> <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#discussion_r3832876697
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/rke2.nix b/nixos/modules/services/cluster/rancher/rke2.nix
> @@ -72,8 +72,9 @@ in
>        '';
>        description = ''
>          List of derivations that provide container images.
> -        All images are linked to {file}`${baseModule.paths.imageDir}` before rke2 starts and are consequently imported
> -        by the rke2 agent. Consider importing the rke2 core and CNI image archives of the rke2 package in
> +        All images are linked into {file}`${baseModule.paths.imageDir}/nixos/` before rke2 starts and are consequently imported
> +        by the rke2 agent, while {file}`${baseModule.paths.imageDir}` itself remains a normal directory that can also be used
> +        for manually added images. Consider importing the rke2 core and CNI image archives of the rke2 package in

Here as well

```suggestion
        by the rke2 agent. Consider importing the rke2 core and CNI image archives of the rke2 package in
```
