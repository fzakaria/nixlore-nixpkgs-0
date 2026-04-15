From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Wed, 15 Apr 2026 18:54:33 +0000
Message-ID: <482821.rc3088708890@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3088646921@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3088646921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3088708890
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

That should be possible. This got carried over from my manual testing of the script changes and I hadn't really thought much of it but I don't see any reason not to remove the extra step. You can also use "--force" here when testing extension updates or if a signature hash (and package hash) changes due to an update that does not increment the package version, which can happen on the MS VSCode Extension Marketplace.
