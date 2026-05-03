From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 18:37:48 +0000
Message-ID: <482821.rc3178577421@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177271864@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177271864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3178577421
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -71,7 +91,34 @@ let
> [...]
> +        ]
> +        ++ lib.optional (
> +          signatureArchive != null && !allowMissingVsceSign && vscode.hasVsceSign
> +        ) verifyVsixSignatureSetupHook
> +        ++ nativeBuildInputs;
> +
> +        # Pass signature archive path to the verification hook
> +        inherit signatureArchive;

@MattSturgeon I changed this so things are a bit cleaner now. It is no longer necessary to send these explicitly like this. They end up on finalAttrs without doing anything special.
