From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Tue, 30 Sep 2025 16:58:51 +0000
Message-ID: <433199.rc2392267654@nixpkgs.nixlore.dev>
In-Reply-To: <433199.rc2387378694@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.rc2387378694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2392267654
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # Remove the install and upgrade hooks
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +
> +    substituteInPlace {plugin.yaml,plugin.complete} \
> +      --replace-fail '$HELM_PLUGIN_DIR' '${placeholder "out"}/${finalAttrs.pname}/bin'

It needs to be in the `$out/helm-schema/bin` directory because of how Helm wants its plugins directory to be structured and how plugins are joined in by the [`wrapHelm`](https://github.com/NixOS/nixpkgs/blob/249c11a05037a4d0312daec87231201a5e482972/pkgs/applications/networking/cluster/helm/wrapper.nix) function

Examples of other plugins:

https://github.com/NixOS/nixpkgs/blob/249c11a05037a4d0312daec87231201a5e482972/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix#L30-L32

https://github.com/NixOS/nixpkgs/blob/249c11a05037a4d0312daec87231201a5e482972/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix#L45

https://github.com/NixOS/nixpkgs/blob/249c11a05037a4d0312daec87231201a5e482972/pkgs/applications/networking/cluster/helm/plugins/helm-diff.nix#L32-L35
