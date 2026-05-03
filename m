From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 00:11:40 +0000
Message-ID: <482821.rc3177400680@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177297214@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177297214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3177400680
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -88,6 +135,25 @@ let
> [...]
> +    if signatureHash != "" then
> +      fetchurl {
> +        url = "${baseUrl}/Microsoft.VisualStudio.Services.VsixSignature${archurl}";
> +        name = "${publisher}-${name}.sigzip";
> +        hash = signatureHash;
> +      }
> +    else
> +      null;

This could probably be improved. I'm fairly new with nix so I probably didn't implement this as cleanly as I probably should have. I will attempt to clean this up some when I address your other findings.
