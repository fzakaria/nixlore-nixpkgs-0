From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Wed, 13 Aug 2025 12:32:24 +0000
Message-ID: <433199.rc2273313939@nixpkgs.nixlore.dev>
In-Reply-To: <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.patch.0def1fd56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2273313939
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/{helm-values-schema-json,schema}
> +    mkdir $out/${finalAttrs.pname}
> +    mv $out/bin $out/${finalAttrs.pname}/bin
> +    install -D plugin.complete --target-directory=$out/${finalAttrs.pname}
> +    install --mode=644 plugin.yaml --target-directory=$out/${finalAttrs.pname}

@yzhou216 I had to move this so it's not in `$out/bin/schema` as when joining multiple plugins into the Helm installation it looked like this otherwise:

```console
$ tree $(helm env HELM_PLUGINS)
├── bin
│   └── schema -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/bin/schema
├── helm-diff
│   ├── bin
│   │   └── diff -> /nix/store/28qphw77b857s1q2whjn9w46fkypqxwq-helm-diff-3.12.4/helm-diff/bin/diff
│   └── plugin.yaml -> /nix/store/28qphw77b857s1q2whjn9w46fkypqxwq-helm-diff-3.12.4/helm-diff/plugin.yaml
└── helm-schema
    ├── plugin.complete -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/helm-schema/plugin.complete
    └── plugin.yaml -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/helm-schema/plugin.yaml
```

But by instead placing it inside `$out/helm-schema/bin/schema` it looks like this:
```console
$ tree $(helm env HELM_PLUGINS)
├── helm-diff
│   ├── bin
│   │   └── diff -> /nix/store/28qphw77b857s1q2whjn9w46fkypqxwq-helm-diff-3.12.4/helm-diff/bin/diff
│   └── plugin.yaml -> /nix/store/28qphw77b857s1q2whjn9w46fkypqxwq-helm-diff-3.12.4/helm-diff/plugin.yaml
└── helm-schema
    ├── bin
    │   └── schema -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/bin/schema
    ├── plugin.complete -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/helm-schema/plugin.complete
    └── plugin.yaml -> /nix/store/grr73s1lqj11x7hcnbc5kaiygn52y8fr-helm-schema-2.2.1/helm-schema/plugin.yaml
```
