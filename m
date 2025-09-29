From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Mon, 29 Sep 2025 10:00:04 +0000
Message-ID: <433199.rc2387378694@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2387378694
X-GitHub-Login: SuperSandro2000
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

```suggestion
      --replace-fail '$HELM_PLUGIN_DIR' '${placeholder "out"}/bin'
```
