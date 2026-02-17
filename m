From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Tue, 17 Feb 2026 14:22:39 +0000
Message-ID: <476372.rc2817300178@nixpkgs.nixlore.dev>
In-Reply-To: <476372.patch.ad337cf73b3e@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev> <476372.patch.ad337cf73b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#discussion_r2817300178
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
> @@ -18,6 +18,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      runHook postBuild
>    '';
>  
> +  # The update script for the wasm-language-tools package itself updates this
> +  # package too, so we disable this update script to avoid sometimes
> +  # accidentally updating just this package by itself.
> +  enableUpdateScript = false;

i actually don't think this is doing what you think its doing. I think this is what you intended:
```
# nixpkgs-update: no auto update
```
see `pkgs/by-name/n2/n2n/package.nix` and https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq
