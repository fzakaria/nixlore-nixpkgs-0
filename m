From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 24 May 2026 17:05:54 +0000
Message-ID: <482821.rc3295012684@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177297214@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177297214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3295012684
X-GitHub-Login: MattSturgeon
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

Ideally we'd consolidate these two functions, but I agree it is beyond the scope of this PR.
