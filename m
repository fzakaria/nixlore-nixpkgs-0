From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Sat, 16 Aug 2025 14:46:20 +0000
Message-ID: <433199.rc2280457313@nixpkgs.nixlore.dev>
In-Reply-To: <433199.rc2273313939@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev> <433199.rc2273313939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#discussion_r2280457313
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

Yeah looking at more plugins they all do the same. And in their docs they _suggest_ using bin dir: <https://helm.sh/docs/topics/plugins/#building-a-plugin> However they don't seem to have it as a requirement. It's ultimately up to the `install.sh` script to decide where to install it (when using `helm plugin install ...` instead of nixpkgs).

Here's the snippet that installs the file for helm schema: https://github.com/losisin/helm-values-schema-json/blob/fe175ef4abf8e0010c02c17d8f1b18e798cca546/scripts/install.sh#L95-L109

Here's the part that installs it for helm diff: https://github.com/databus23/helm-diff/blob/22c4a292c24fbc54daece881952d0b0399aa2a06/install-binary.sh#L122-L133

I can't find any "default install script" that Helm would use. So I cannot find any "toplevel recommended approach"
