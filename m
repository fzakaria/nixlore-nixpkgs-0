From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: test and work around upstream bug#81105
Date: Wed, 10 Jun 2026 18:09:34 +0000
Message-ID: <528764.rc3390492586@nixpkgs.nixlore.dev>
In-Reply-To: <528764.patch.553af601e92a@nixpkgs.nixlore.dev>
References: <528764@nixpkgs.nixlore.dev> <528764.patch.553af601e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528764#discussion_r3390492586
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
> @@ -72,6 +72,16 @@ least specific (the system profile)"
>                           (nix--profile-paths))
>                   woman-manpath)))
>  
> +;;; Make info manuals of installed elisp pkgs available (work around Emacs bug#81105)
> +(when-let* ((path (getenv "INFOPATH")))
> +  ;; Normally, Emacs 31 extends `Info-default-directory-list' when activating elisp pkgs.
> +  ;; We add a trialing path-separator ":" to INFOPATH when needed

```suggestion
  ;; We add a trailing path-separator ":" to INFOPATH when needed
```
