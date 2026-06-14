From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s,rke2: clean up manifests via linkFarm on config changes
Date: Sun, 14 Jun 2026 08:14:56 +0000
Message-ID: <520433.rc3409236425@nixpkgs.nixlore.dev>
In-Reply-To: <520433.rc3299639023@nixpkgs.nixlore.dev>
References: <520433@nixpkgs.nixlore.dev> <520433.rc3299639023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520433#discussion_r3409236425
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -837,49 +840,54 @@ let
>  
>          environment.systemPackages = [ config.services.${name}.package ];
>  
> -        # Use systemd-tmpfiles to activate content
> +        # Manifests managed via /etc: /etc/rancher/${name}/manifests → linkFarm
> +        environment.etc."rancher/${name}/manifests".source =

+1, I don't think there's any need for the intermediary /etc dir. The PR could probably be simplified a lot if it instead just replaced the current individual manifest links with one to a `linkFarm`
