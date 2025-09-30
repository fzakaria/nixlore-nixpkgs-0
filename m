From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Tue, 30 Sep 2025 17:16:43 +0000
Message-ID: <433199.rc2392309761@nixpkgs.nixlore.dev>
In-Reply-To: <433199.rc2387385786@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.rc2387385786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2392309761
X-GitHub-Login: applejag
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

I feel like the `plugin.yaml` shouldn't be using neither 666 nor 777. It doesn't need to be writable nor executable.

And for helm plugins its a bit of a special case. The path to the binary is defined in each plugin's `plugin.yaml`. And it's convention (for helm plugins) to place the binary in `$out/${plugin-name}/bin/${plugin-name}`
