From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Wed, 13 Aug 2025 10:38:51 +0000
Message-ID: <433199.rc2272907470@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2272907470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postInstall = ''
> +    install -dm755 $out/${finalAttrs.pname}/
> +    mv $out/bin/helm-values-schema-json $out/${finalAttrs.pname}/schema
> +    rm -r $out/bin
> +    install -m644 -Dt $out/${finalAttrs.pname} plugin.yaml
> +    install -m755 -Dt $out/${finalAttrs.pname} plugin.complete
> +    patchShebangs $out/${finalAttrs.pname}/plugin.complete

```suggestion
    install -D $out/bin/helm-values-schema-json $out/${finalAttrs.pname}/schema
    rm -rf $out/bin
    install --mode=644 plugin.yaml --target-directory=$out/${finalAttrs.pname}
    install plugin.complete --target-directory=$out/${finalAttrs.pname}
```

Cleanup
