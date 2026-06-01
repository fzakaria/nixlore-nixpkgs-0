From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Mon, 01 Jun 2026 15:41:41 +0000
Message-ID: <514753.rc3335376242@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc3233290430@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc3233290430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r3335376242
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

I think the parameter `jq` and `moreutils` of `callPackage` for `wgsl-analyzer.wgsl-analyzer` https://github.com/NixOS/nixpkgs/blob/c4b3f18fc7edc4eaa715ff1a808152d003028405/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix#L4-L5 https://github.com/NixOS/nixpkgs/blob/c4b3f18fc7edc4eaa715ff1a808152d003028405/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix#L17-L26 should get replaced by `buildPackages` and `lib.getExe` around them like eb4a90e33f8fc0a2518f5088753c4e6addbfce4f
