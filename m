From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{k3s,rke2}: avoid IFD when generating auto-deploy chart manifests
Date: Fri, 18 Sep 2026 13:31:35 +0000
Message-ID: <561842.rc4047168464@nixpkgs.nixlore.dev>
In-Reply-To: <561842.patch.011c1bdb102b@nixpkgs.nixlore.dev>
References: <561842@nixpkgs.nixlore.dev> <561842.patch.011c1bdb102b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561842#discussion_r4047168464
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -162,15 +154,33 @@ let
> [...]
> +            extraFiles = map (
> +              x:
> +              if builtins.isAttrs x then
> +                pkgs.writers.writeJSON "auto-deploy-chart-${name}-extra" x
> +              else
> +                mkExtraDeployManifest x
> +            ) value.extraDeploy;
> +            allFiles = [ crFile ] ++ extraFiles;

```suggestion
            allFiles = [ crFile ] ++ map mkExtraDeployManifest value.extraDeploy;
```
`mkExtraDeployManifest` already handles the `isAttrs` case, I'd also collapse it into the `allFiles` declaration for readability
