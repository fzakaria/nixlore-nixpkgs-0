From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Thu, 14 Aug 2025 00:05:02 +0000
Message-ID: <433199.rc2274902435@nixpkgs.nixlore.dev>
In-Reply-To: <433199.rc2273313939@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.rc2273313939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2274902435
X-GitHub-Login: yzhou216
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

Sounds good, as long as this is the convention for other helm plugins.  Have you checked?
