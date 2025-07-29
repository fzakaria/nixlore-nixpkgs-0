From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 06:22:09 +0000
Message-ID: <426156.rc2238655033@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238655033
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    for item in ${depsBin}/bin/*; do
> +        ln -s $(readlink -mn $item) \
> +              $out/bin/$(basename $item)
> +    done
> +  '';
> +
> +  # Workaround: some lisp files failed to compile
> +  ignoreCompilationError = true;

It would be good to remove this.

There are two kinds of errors.

```
eaf.el:168:11: Error: Cannot open load file: No such file or directory, eaf-epc
extension/eaf-all-the-icons.el:33:11: Error: Cannot open load file: No such file or directory, all-the-icons
```

For this kind of errors, we should fix them in Nixpkgs by adding needed files to `EMACSLOADPATH` before compilation.

```
eaf.el:660:11: Error: `add-to-list' can't use lexical var `environments'; use `push' or `cl-pushnew'
Error: void-function ("/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy47-emacs-eaf-0-unstable-2025-06-28/share/emacs/site-lisp/elpa/eaf-20250628.0/eaf.el" eaf-emacs-not-use-reparent-technology)
/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy47-emacs-eaf-0-unstable-2025-06-28/share/emacs/site-lisp/elpa/eaf-20250628.0/extension/eaf-mail.el:96:21: Warning: the function `mm-handle-type' is not known t>  signal(void-function ("/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy47-emacs-eaf-0-unstable-2025-06-28/share/emacs/site-lisp/elpa/eaf-20250628.0/eaf.el" eaf-emacs-not-use-reparent-technology))
  comp--native-compile("/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy47-emacs-eaf-0-unstable-2025-06-28/share/emacs/site-lisp/elpa/eaf-20250628.0/eaf.el")
  batch-native-compile()
  command-line-1(("-f" "package-activate-all" "--eval" "(setq native-comp-eln-load-path (cdr native-comp-eln-load-path))" "--eval" "(let ((default-directory \"/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy>  command-line()
  normal-top-level()
Symbol's function definition is void: "/nix/store/g9rrwk69jzqqkn3nabawkw8aaqc5iy47-emacs-eaf-0-unstable-2025-06-28/share/emacs/site-lisp/elpa/eaf-20250628.0/eaf.el", eaf-emacs-not-use-reparent-technol>
```

For this kind of errors, we should report it to upstream or make PRs to upstream.  The fixes should be simple.
