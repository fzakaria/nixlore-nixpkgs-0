From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 18:31:02 +0000
Message-ID: <482821.rc3178569597@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177297214@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177297214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3178569597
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

@MattSturgeon I made a small consolidation around the URL but avoided a larger refactor to avoid impacting vscodeExts2nix.nix which also uses this function. Switching the file to return a fetchurl derivation would require updating vscodeExts2nix.nix's call site. Which should probably go in another PR that is more focused on refactoring these patterns. Although I'm not opposed to doing that here if that is the general consensus. 

For the dedup itself I extracted a small mktplcAssetBaseUrl helper in vscode-utils.nix:
```nix
mktplcAssetBaseUrl =
  { publisher, name, version, ... }:
  "https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname";
```
fetchSignatureFromVscodeMarketplace now uses it instead of inlining the literal. The duplication shrinks without moving the public shape of mktplcExtRefToFetchArgs.nix
