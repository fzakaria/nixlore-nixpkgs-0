From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.pdf-meta-edit: replace pdftk program
Date: Fri, 12 Sep 2025 08:28:18 +0000
Message-ID: <442282.rc2343419429@nixpkgs.nixlore.dev>
In-Reply-To: <442282.patch.9c4d1466bf71@nixpkgs.nixlore.dev>
References: <442282@nixpkgs.nixlore.dev> <442282.patch.9c4d1466bf71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442282#discussion_r2343419429
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1603,6 +1603,15 @@ let
>  
>            pastery = ignoreCompilationError super.pastery; # elisp error
>  
> +          pdf-meta-edit = super.pdf-meta-edit.overrideAttrs (attrs: {
> +            patches = [ ./pdf-meta-edit-use-command.diff ];
> +
> +            postPatch = ''

It is always a good style to respect `attrs.postPatch`
```suggestion
            postPatch = attrs.postPatch or "" + "\n" + ''
```

Currently, there is no difference between these two styles.  However, my suggestion is more future-proofing.
