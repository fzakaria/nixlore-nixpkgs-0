From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Wed, 26 Aug 2026 19:44:16 +0000
Message-ID: <520433.rc3866159099@nixpkgs.nixlore.dev>
In-Reply-To: <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3866159099
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -837,49 +840,57 @@ let
> [...]
> +              mkChartTarget = name: if (lib.hasSuffix ".tgz" name) then name else name + ".tgz";
> +              mkChartRule = target: source: {
> +                name = "${staticContentChartDir}/${mkChartTarget target}";
> +                value = {
> +                  "L+".argument = "${source}";
> +                };
> +              };
> +            in

Why is this deleted from the upper `let ... in` block and moved down here to a new block? Please try to keep the diff small by not moving around stuff, or elaborate why this is an improvement
