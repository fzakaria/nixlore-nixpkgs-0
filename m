From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumno: init at 0-unstable-2025-08-13
Date: Thu, 14 Aug 2025 09:05:01 +0000
Message-ID: <433540.rc2276007376@nixpkgs.nixlore.dev>
In-Reply-To: <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
References: <433540@nixpkgs.nixlore.dev> <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433540#discussion_r2276007376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rumno.nix b/nixos/modules/services/misc/rumno.nix
> @@ -0,0 +1,63 @@
> +{ config
> +, lib
> +, pkgs
> +, ...
> +}:

Use the new/RFC style `nixfmt`.  This is the older style.

Edit: Looks like you are also an Emacs user, here's my Eglot config for `nix-ts-mode`:

```elisp
(use-package eglot
  :hook
  ;; Format on save
  (eglot-managed-mode . (lambda () (add-hook 'before-save-hook #'eglot-format-buffer t t)))
  ((nix-ts-mode
    rust-ts-mode)
   . eglot-ensure)
  :config
  (dolist (config '((nix-ts-mode . ("nil" :initializationOptions
                                    (:formatting (:command ["nixfmt"]))))
                    (rust-ts-mode . ("rust-analyzer" :initializationOptions
                                     (:check (:command "clippy"))))))
    (let ((major-mode (car config))
          (contact (cdr config)))
      (add-to-list 'eglot-server-programs (cons major-mode contact))))
  (setq-default eglot-workspace-configuration
		'((:gopls . ((gofumpt . t)
			     (hints . ((assignVariableTypes . t)
				  (compositeLiteralFields . t))))))))
```
