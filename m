From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Wed, 13 Aug 2025 11:42:14 +0000
Message-ID: <433199.rc2273121280@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2273121280
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +  '';
> +
> +  postInstall = ''
> +    install -D $out/bin/helm-values-schema-json $out/${finalAttrs.pname}/schema
> +    rm -rf $out/bin
> +    install --mode=644 plugin.yaml --target-directory=$out/${finalAttrs.pname}
> +    install plugin.complete --target-directory=$out/${finalAttrs.pname}

```suggestion
    mv $out/bin/helm-values-schema-json $out/bin/schema
    install -D plugin.complete --target-directory=$out/${finalAttrs.pname}
    install --mode=644 plugin.yaml --target-directory=$out/${finalAttrs.pname}
```
