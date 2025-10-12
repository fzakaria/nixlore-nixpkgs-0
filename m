From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sun, 12 Oct 2025 03:12:59 +0000
Message-ID: <447750.rc2423306887@nixpkgs.nixlore.dev>
In-Reply-To: <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev> <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#discussion_r2423306887
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -74,16 +75,15 @@ let
>        postInstall = ''
>          dir=$out/libexec/terraform-providers/${provider-source-address}/${version}/''${GOOS}_''${GOARCH}
>          mkdir -p "$dir"
> -        mv $out/bin/* "$dir/terraform-provider-$(basename ${provider-source-address})_${version}"
> +        mv $out/bin/* "$dir/terraform-provider-${namespaced}_${version}"

This shouldn't be changed to namespaced.
