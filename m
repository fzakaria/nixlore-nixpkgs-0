From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Tue, 17 Feb 2026 17:36:12 +0000
Message-ID: <476372.rc2818231061@nixpkgs.nixlore.dev>
In-Reply-To: <476372.rc2817300178@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev> <476372.rc2817300178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#discussion_r2818231061
X-GitHub-Login: samestep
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

Oh... hmm, are we sure that'll actually do what we want? I'm concerned that that will prevent nixpkgs-update from editing this file entirely, whereas what we actually want is to disable the update script from running on this package but allow the update script on the other package to edit this file. Is that what this comment will do?
