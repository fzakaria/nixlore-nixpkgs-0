From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Fri, 21 Aug 2026 20:06:36 +0000
Message-ID: <520433.rc3833321896@nixpkgs.nixlore.dev>
In-Reply-To: <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3833321896
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -837,49 +840,57 @@ let
> [...]
> +            pkgs.linkFarm "${name}-manifests" (
> +              lib.mapAttrsToList (_: v: {
> +                name = v.target;
> +                path = v.source;
> +              }) enabledManifests
> +            )
> +          }" "${manifestDir}/nixos"
> +        '';

Linking should be done via `systemd.tmpfiles`, since all other content is also linked via tmpfiles
