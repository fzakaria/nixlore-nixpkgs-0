From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 21:21:35 +0000
Message-ID: <436020.rc2296810923@nixpkgs.nixlore.dev>
In-Reply-To: <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296810923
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

I do not think this comment is helpful.  It just describes *what* but not *why*.  Please replace it with a link to https://github.com/NixOS/nixpkgs/pull/170467.
