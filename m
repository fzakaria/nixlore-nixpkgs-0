From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 16 Apr 2026 16:24:35 +0000
Message-ID: <482821.rc3094740054@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3088646921@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3088646921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3094740054
X-GitHub-Login: cavebatsofware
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

@Zaczero I updated the script to auto-detect the presence of signatureHash so it is not necessary to pass the extraArgs there unless the package builder wants to auto-poulate the signatureHash field when it is not present. It is more of a debug/manual flag with auto-detect available.
