From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Tue, 02 Jun 2026 06:50:45 +0000
Message-ID: <514753.rc3339215075@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233290430@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3339215075
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -82,6 +84,34 @@ let
> [...]
> +          in
> +          if executableConfig == { } then
> +            original
> +          else
> +            original
> +            + ''
> +              cd "$out/$installPrefix"
> +              ${lib.getExe jq} -e '

no, you don't need to: since they come from `nativeBuildInputs`, the versions on the PATH during `postPatch` will be the ones from `buildPackages` (and in fact, that is the difference between `buildInputs` and `nativeBuildInputs`, see [the "Specifying dependencies" section](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies) of the nixpkgs manual), so there is no need to explicitly use `lib.getExe buildPackages.jq` here since the correct version will be on the PATH.
