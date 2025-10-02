From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Thu, 02 Oct 2025 08:25:42 +0000
Message-ID: <447847.rc2397704473@nixpkgs.nixlore.dev>
In-Reply-To: <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev> <447847.patch.ac4abf7f7ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#discussion_r2397704473
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -0,0 +1,906 @@
> [...]
> +          // (builtins.listToAttrs (map mkImageRule cfg.images))
> +          // (lib.optionalAttrs (cfg.containerdConfigTemplate != null) {
> +            ${containerdConfigTemplateFile} = {
> +              "L+".argument = "${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate}";
> +            };
> +          });
> +
> +        systemd.services.${name} =

The RKE2 service was named only `rke2` initially, but there was a commit to append the role: https://github.com/NixOS/nixpkgs/commit/7f6cd3837d86cb4bf15eb06913b8f75f572a9d90 

Looks like it was only done for the killall script but I don't know the background. I think it's better to append the role for rke2
