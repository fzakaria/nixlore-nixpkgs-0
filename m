From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Mon, 29 Sep 2025 10:02:24 +0000
Message-ID: <433199.rc2387385786@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2387385786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --replace-fail '$HELM_PLUGIN_DIR' '${placeholder "out"}/${finalAttrs.pname}/bin'
> +  '';
> +
> +  postInstall = ''
> +    install -D plugin.complete --target-directory=$out/${finalAttrs.pname}
> +    install --mode=644 plugin.yaml --target-directory=$out/${finalAttrs.pname}
> +    mv $out/bin/{helm-values-schema-json,schema}
> +    mv $out/bin $out/${finalAttrs.pname}

pname is not supposed to be substituted like this, especially not with finalAttrs.

In $out/bin binaries should life and other files should probably be under $out/share/$NAME

```suggestion
    install -D plugin.complete -t $out/share/helm-schema/
    install plugin.yaml -t $out/share/helm-schema/
```
Setting mode is useless as nix always uses 666 or 777.
