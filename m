From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Wed, 10 Jun 2026 18:11:52 +0000
Message-ID: <528764.rc3390507087@nixpkgs.nixlore.dev>
In-Reply-To: <528764.rc3390484845@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev> <528764.rc3390484845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#discussion_r3390507087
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

This was stolen from [info.el][1].  I think there must be some reason, which I do not know 😅, making them writing like this.

No strong opinion on this.

[1]: https://github.com/emacs-mirror/emacs/blob/8decb653ffd8b046ffcccb5e9aa2e8a820ce6ab0/lisp/info.el#L769
