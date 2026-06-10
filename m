From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Wed, 10 Jun 2026 18:56:43 +0000
Message-ID: <528764.rc3390793421@nixpkgs.nixlore.dev>
In-Reply-To: <528764.patch.553af601e92a@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev> <528764.patch.553af601e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#discussion_r3390793421
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -72,6 +72,16 @@ least specific (the system profile)"
> [...]
> +(when-let* ((path (getenv "INFOPATH")))
> +  ;; Normally, Emacs 31 extends `Info-default-directory-list' when activating elisp pkgs.
> +  ;; We add a trailing path-separator ":" to INFOPATH when needed
> +  ;; to ensure `Info-default-directory-list' is used to initialize `Info-directory-list'.
> +  (setenv "INFOPATH"
> +          (if (string-match-p (concat (regexp-quote path-separator) "\\'") path)
> +              path
> +            (concat path path-separator))))

```suggestion
  (unless (string-suffix-p path-separator path)
      (setenv "INFOPATH" (concat path path-separator))))
```
(Sorry, can’t resolve my previous comment.)

I think I like this form even better.
