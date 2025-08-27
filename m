From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: replace fetchFromSavannah with mirror
Date: Wed, 27 Aug 2025 21:06:00 +0000
Message-ID: <437637.rc2305299083@nixpkgs.nixlore.dev>
In-Reply-To: <437637.rc2305146417@nixpkgs.nixlore.dev>
References: <437637@nixpkgs.nixlore.dev> <437637.rc2305146417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437637#discussion_r2305299083
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -199,11 +200,14 @@ mkDerivation (finalAttrs: {
>      ];
>  
>    postPatch = lib.concatStringsSep "\n" [
> +    (lib.optionalString srcRepo ''
> +      rm -fr .git
> +    '')

I keep the style from @normalcea.  And I guess normalcea uses that style to be consistent with existing code: https://github.com/NixOS/nixpkgs/blob/ed4f41c4faadb031602257a541ceb98b64a900e9/pkgs/applications/editors/emacs/make-emacs.nix#L203-L205

I do not have opinions about which style to use and I think both styles are fine.
