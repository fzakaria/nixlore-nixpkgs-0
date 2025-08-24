From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 22:00:18 +0000
Message-ID: <436020.rc2296827072@nixpkgs.nixlore.dev>
In-Reply-To: <436020.rc2296810923@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.rc2296810923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296827072
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -200,9 +199,12 @@ mkDerivation (finalAttrs: {
> [...]
>  
>    postPatch = lib.concatStringsSep "\n" [
> -    (lib.optionalString srcRepo ''
> -      rm -fr .git
> -    '')
> +
> +    # Delete bundled byte-compiled elisp files and generated autoloads
> +    # whenever present.

I agree that #170426 is better.

However, I think `to ensure they are recompiled` is a bit misleading.  Our goal is not to recompile them.  We delete them to make native compilation happen.

Maybe just a link to #170426 is enough?
