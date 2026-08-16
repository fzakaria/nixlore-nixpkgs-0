From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sun, 16 Aug 2026 04:14:13 +0000
Message-ID: <552866.rc3790918570@nixpkgs.nixlore.dev>
In-Reply-To: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev> <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866#discussion_r3790918570
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -489,6 +489,49 @@ let
> [...]
> +                                         (eq (car form) (quote defconst)))
> +                                (cond
> +                                 ((eq (nth 1 form) (quote telega-tdlib-min-version))
> +                                  (setq min-version (nth 2 form)
> +                                        min-found t))
> +                                 ((eq (nth 1 form) (quote telega-tdlib-max-version))
> +                                  (setq max-version (nth 2 form)
> +                                        max-found t))))))

I am confused by this `while` loop:  what are you looping through?  I guess you want to loop through `form` but forgot to update it?
