From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Sat, 23 Aug 2025 00:22:03 +0000
Message-ID: <435964.rc2294966159@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294812253@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294812253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294966159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -200,9 +199,12 @@ mkDerivation (finalAttrs: {
>      ];
>  
>    postPatch = lib.concatStringsSep "\n" [
> -    (lib.optionalString srcRepo ''
> -      rm -fr .git
> -    '')
> +
> +    # Delete bundled byte-compiled elisp files and generated autoloads

This was not correct, it was ruby which caused the large rebuild count. Emacs only gets 11-100.  Unless this comment was targeted towards ruby, which oops.
