From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:41:38 +0000
Message-ID: <553241.rc3805631275@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.15e2a36584dd@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.15e2a36584dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805631275
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      # Taken from the steps of `make compile` in the upstream repo
> +      make build-release DUNE=dune LINKING_MODE=static
> +      ln -s ${ocamlPackages.superbol-studio-oss}/bin/superbol-free _dist
> +      npx vsce package --no-git-tag-version	--no-update-package-json \
> +        --out package.vsix ${finalAttrs.version}

Args of mkDerivation become environment variables

```suggestion
        --out package.vsix "$version"
```
