From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Fri, 21 Aug 2026 20:00:45 +0000
Message-ID: <520433.rc3833289035@nixpkgs.nixlore.dev>
In-Reply-To: <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3833289035
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -29,7 +29,10 @@ let
>        containerdConfigTemplateFile = "/var/lib/rancher/${name}/agent/etc/containerd/config.toml.tmpl";
>        staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
>  
> -      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml_1_2 { };
> +      # Merge manifest with manifests generated from auto deploying charts, keep only enabled manifests
> +      enabledManifests = lib.filterAttrs (_: v: v.enable) (cfg.autoDeployCharts // cfg.manifests);
> +
> +      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml { };

See https://github.com/NixOS/nixpkgs/commit/24720865f562c4b839e246c1e78df97e157afe96

```suggestion
      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml_1_2 { };
```
