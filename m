From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Wed, 13 Aug 2025 12:22:06 +0000
Message-ID: <433199.rc2273279871@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2273279871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X 'main.Version=v${finalAttrs.version}'"
> +  ];
> +
> +  # NOTE: Remove the install and upgrade hooks.
> +  postPatch = ''
> +    sed -i '/^hooks:/,+2 d' plugin.yaml

```suggestion
  postPatch = ''
    # Remove the install and upgrade hooks
    sed -i '/^hooks:/,+2 d' plugin.yaml

```

Cleanup
