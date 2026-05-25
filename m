From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Mon, 25 May 2026 19:21:46 +0000
Message-ID: <520433.rc3299660753@nixpkgs.nixlore.dev>
In-Reply-To: <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.patch.7cc2e61f1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3299660753
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -837,49 +840,54 @@ let
> [...]
> +            path = v.source;
> +          }) enabledManifests);
> +
> +        # Static symlink from k3s/rke2 manifest dir to /etc:
> +        # k3s/rke2 scan subdirectories recursively (filepath.Walk),
> +        # so files under nixos/ are picked up. The symlink target
> +        # never changes, only the contents at the target do.
> +        system.activationScripts.rancher-manifest-symlink = lib.stringAfter [ "etc" ] ''

This link could also be created with `systemd.tmpfiles`
