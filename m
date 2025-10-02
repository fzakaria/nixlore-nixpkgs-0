From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Thu, 02 Oct 2025 18:48:34 +0000
Message-ID: <447847.rc2399766475@nixpkgs.nixlore.dev>
In-Reply-To: <447847.rc2397644388@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev> <447847.rc2397644388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#discussion_r2399766475
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
> @@ -0,0 +1,906 @@
> [...]
> +              config.services.k3s.package.airgap-images
> +            ]
> +          '';
> +          description = ''
> +            List of derivations that provide container images.
> +            All images are linked to {file}`${imageDir}` before ${name} starts and consequently imported
> +            by the ${name} agent. Consider importing the k3s airgap images archive of the k3s package in
> +            use, if you want to pre-provision this node with all k3s container images. This option

Good catch, I missed this one. There are still a few references to the k3s docs left, but since the docs are nearly identical it should be fine IMO.
