From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 21:51:14 +0000
Message-ID: <436020.rc2296818941@nixpkgs.nixlore.dev>
In-Reply-To: <436020.rc2296810923@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.rc2296810923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296818941
X-GitHub-Login: ghost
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

I think linking https://github.com/NixOS/nixpkgs/issues/170426 instead would be better since it describes the issue that this snippet resolves. What do you think of this?

```nix
    # Delete bundled byte-compiled elisp files and generated autoloads
    # whenever present to ensure they are recompiled during the build.
    # Context: https://github.com/NixOS/nixpkgs/issues/170426
    ''
      find . -type f \( -name "*.elc" -o -name "*loaddefs.el" \) -exec rm {} \;
    ''
```
