From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Wed, 15 Apr 2026 18:42:18 +0000
Message-ID: <482821.rc3088646921@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.0bb09f90f192@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.0bb09f90f192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3088646921
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -18,6 +23,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      ln -s "${claude-code}/bin/claude" "$out/$installPrefix/resources/native-binary/claude"
>    '';
>  
> +  passthru.updateScript = vscode-extension-update-script {
> +    extraArgs = [ "--with-signature" ];

The need for --with-signature feels awkward to use. Couldn't the update script detect signature mode depending on e.g. whether signatureHash is specified?
