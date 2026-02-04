From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 11:45:27 +0000
Message-ID: <486664.rc2763592634@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2760772457@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2760772457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2763592634
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/import/main.lisp b/pkgs/development/lisp-modules/import/main.lisp
> @@ -49,7 +49,7 @@
>            (truename "imported.nix")))
>  
>  (defun run-nix-formatter ()
> -  (uiop:run-program '("nixfmt" "imported.nix")))
> +  (uiop:run-program '("treefmt" "imported.nix")))

After reading the accompanying change to `pkgs/development/lisp-modules/shell.nix`, it looks like `treefmt` will be available when running this via the provided dev shell.

That said, since this code path depends on the shell setup, it would still be good to have @Uthar's ACK that the full workflow works end-to-end (i.e., running `sbcl --script import/main.lisp`).
