From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Wed, 10 Jun 2026 18:24:28 +0000
Message-ID: <528764.rc3390591522@nixpkgs.nixlore.dev>
In-Reply-To: <528764.rc3390484845@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev> <528764.rc3390484845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#discussion_r3390591522
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -72,6 +72,16 @@ least specific (the system profile)"
> [...]
>  
> +;;; Make info manuals of installed elisp pkgs available (work around Emacs bug#81105)
> +(when-let* ((path (getenv "INFOPATH")))
> +  ;; Normally, Emacs 31 extends `Info-default-directory-list' when activating elisp pkgs.
> +  ;; We add a trialing path-separator ":" to INFOPATH when needed
> +  ;; to ensure `Info-default-directory-list' is used to initialize `Info-directory-list'.
> +  (setenv "INFOPATH"
> +          (if (string-match-p (concat (regexp-quote path-separator) "\\'") path)

It was [23 years old][1], actually.  And `string-suffix-p` was introduced in Emacs 24 in 2012.


[1]: https://github.com/emacs-mirror/emacs/commit/3a59b662bd36a14d60070287b2f2ec4c22c03568

I'll use `string-suffix-p` then.  Thanks!
