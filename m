From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Wed, 08 Oct 2025 14:42:40 +0000
Message-ID: <447847.rc2414104573@nixpkgs.nixlore.dev>
In-Reply-To: <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev> <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#discussion_r2414104573
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -0,0 +1,968 @@
> [...]
> +          (lib.mapAttrs' (_: v: mkManifestRule v) enabledManifests)
> +          // (builtins.listToAttrs (map mkImageRule cfg.images))
> +          // (lib.optionalAttrs (cfg.containerdConfigTemplate != null) {
> +            ${containerdConfigTemplateFile} = {
> +              "L+".argument = "${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate}";
> +            };
> +          })
> +          // (lib.mapAttrs' (n: v: mkChartRule n v) helmCharts);

```suggestion
          // (lib.optionalAttrs staticContentSupport (lib.mapAttrs' mkChartRule helmCharts));
```
