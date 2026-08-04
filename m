From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chrischinchilla.vscode-pandoc: build from source
Date: Tue, 04 Aug 2026 13:39:44 +0000
Message-ID: <549024.rc3713050777@nixpkgs.nixlore.dev>
In-Reply-To: <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
References: <549024@nixpkgs.nixlore.dev> <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549024#discussion_r3713050777
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix b/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix
> @@ -1,30 +1,71 @@
> [...]
>  }:
>  
> -vscode-utils.buildVscodeMarketplaceExtension {
> -  mktplcRef = {
> -    name = "vscode-pandoc";
> -    publisher = "chrischinchilla";
> +let
> +  vsix = stdenv.mkDerivation (finalAttrs: {

Nit 2: consider just calling this variable `src` instead of `vsix`
