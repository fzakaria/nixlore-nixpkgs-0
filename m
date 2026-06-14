From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 20:04:13 +0000
Message-ID: <531487.rc3410152455@nixpkgs.nixlore.dev>
In-Reply-To: <531487.rc3410073264@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.rc3410073264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3410152455
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
> @@ -20,5 +20,21 @@ in
> [...]
> +
> +    # We need to run this in postInstall for package directory to become available
> +    postInstall =
> +      (old.postInstall or "")
> +      + "\n"
> +      + ''
> +        pushd $out/share/emacs/site-lisp/elpa/jabber-**/src
> +        make CC=$CC

Added removal of `src` contents.
