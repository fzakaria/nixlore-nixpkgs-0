From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Fri, 21 Aug 2026 18:49:43 +0000
Message-ID: <552640.rc3832839852@nixpkgs.nixlore.dev>
In-Reply-To: <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev> <552640.patch.12685fe63767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#discussion_r3832839852
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -849,13 +849,22 @@ let
> [...]
> -              value = {
> -                "L+".argument = "${image}";
> -              };
> -            };
> +            # Build a single store directory containing symlinks to all
> +            # container images declared in the NixOS configuration. The
> +            # directory's store path changes whenever any image changes, so
> +            # ${name} re-imports images on every generation switch. It is

```suggestion
            # k3s/rke2 re-imports images on every generation switch. It is
```
