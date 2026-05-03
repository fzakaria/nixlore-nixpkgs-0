From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 00:09:46 +0000
Message-ID: <482821.rc3177399178@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177271864@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177271864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177399178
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

Related to your other comment about this, I do think your suggestion would simplify things some. I'll make some changes to that effect and do another round of testing.
