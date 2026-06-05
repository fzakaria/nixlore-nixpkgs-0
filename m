From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Fri, 05 Jun 2026 15:37:28 +0000
Message-ID: <514753.rc3363707413@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233290430@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3363707413
X-GitHub-Login: n0099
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

So what's the point of [`bd36a61` (#519759)](https://github.com/NixOS/nixpkgs/pull/519759/changes/bd36a617cbbb8e03342a322bbcca3490f26b2481) ?
