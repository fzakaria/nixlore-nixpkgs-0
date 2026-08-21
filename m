From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Fri, 21 Aug 2026 18:54:33 +0000
Message-ID: <552640.rc3832870350@nixpkgs.nixlore.dev>
In-Reply-To: <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev> <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#discussion_r3832870350
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/k3s.nix b/nixos/modules/services/cluster/rancher/k3s.nix
> @@ -74,8 +74,9 @@ in
>        '';
>        description = ''
>          List of derivations that provide container images.
> -        All images are linked to {file}`${baseModule.paths.imageDir}` before k3s starts and are consequently imported
> -        by the k3s agent. Consider importing the k3s airgap images archive of the k3s package in
> +        All images are linked into {file}`${baseModule.paths.imageDir}/nixos/` before k3s starts and are consequently imported
> +        by the k3s agent, while {file}`${baseModule.paths.imageDir}` itself remains a normal directory that can also be used
> +        for manually added images. Consider importing the k3s airgap images archive of the k3s package in

I think the sentence about `imageDir` remaining a normal directory does not provide value.

```suggestion
        by the k3s agent. Consider importing the k3s airgap images archive of the k3s package in
```
