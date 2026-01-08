From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 07:41:24 +0000
Message-ID: <477666.rc2671244353@nixpkgs.nixlore.dev>
In-Reply-To: <477666.rc2669410862@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev> <477666.rc2669410862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#discussion_r2671244353
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1764,14 +1764,6 @@ let
> [...]
>  
> -          ws-butler = super.ws-butler.overrideAttrs (old: {
> -            # work around https://github.com/NixOS/nixpkgs/issues/436534
> -            src = pkgs.fetchFromSavannah {
> -              repo = "emacs/nongnu";
> -              inherit (old.src) rev outputHash outputHashAlgo;
> -            };
> -          });

That's funny because the build works fine for me ...

What is the final take on it? Should we remove the override and fix the URL upstream?
