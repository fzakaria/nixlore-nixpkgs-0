From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Wed, 19 Aug 2026 13:03:35 +0000
Message-ID: <553241.rc3813187624@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805623814@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805623814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3813187624
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      # Taken from the steps of `make compile` in the upstream repo
> +      make build-release DUNE=dune LINKING_MODE=static
> +      ln -s ${ocamlPackages.superbol-studio-oss}/bin/superbol-free _dist
> +      npx vsce package --no-git-tag-version	--no-update-package-json \

Just changed it to use the `vsce` package Nixpkgs has, as other vscode extensions do.
