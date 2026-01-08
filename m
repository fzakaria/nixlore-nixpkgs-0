From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 18:53:01 +0000
Message-ID: <477666.rc2673499488@nixpkgs.nixlore.dev>
In-Reply-To: <477666.patch.efb7f2ae1422@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev> <477666.patch.efb7f2ae1422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#discussion_r2673499488
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1765,10 +1765,9 @@ let
>            workgroups2 = ignoreCompilationError super.workgroups2; # elisp error
>  
>            ws-butler = super.ws-butler.overrideAttrs (old: {
> -            # work around https://github.com/NixOS/nixpkgs/issues/436534
> -            src = pkgs.fetchFromSavannah {
> -              repo = "emacs/nongnu";
> -              inherit (old.src) rev outputHash outputHashAlgo;
> +            # TODO: Remove override when URL was updated in MELPA.

Ideally we should put the MELPA PR in this comment.  But it will be removed in the next elisp bump so not a big deal.
