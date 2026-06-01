From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Mon, 01 Jun 2026 14:24:50 +0000
Message-ID: <514753.rc3334866026@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233290430@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3334866026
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

looking at these:
- `charliemarsh.ruff`, `kamadorueda.alejandra`, and `wgsl-analyzer.wgsl-analyzer` all use the binary at runtime, so they reference the host package, not the `buildPackages` one
- `language-packs.nix`'s use of it are just for interpolation in a script, so they're actually _invoked_ at runtime, therefore they should use host
- finally, `vscode-utils.nix` uses it to get the path to the binary/package that will invoked at runtime, so it should be host; and anyway, it receives the package from its caller, so it is not its responsability to guess whether it should be a build or host package

tldr: they're all fine as they currently are
