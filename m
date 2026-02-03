From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Tue, 03 Feb 2026 20:02:14 +0000
Message-ID: <486664.rc2760772457@nixpkgs.nixlore.dev>
In-Reply-To: <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2760772457
X-GitHub-Login: jfly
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

@Uthar, could you test this change out? I couldn't figure out how to run it:
```console
$ cd pkgs/development/lisp-modules
$ nix-shell

[nix-shell:~/src/github.com/NixOS/nixpkgs/pkgs/development/lisp-modules]$ sbcl --script import/main.lisp
Unhandled PACKAGE-DOES-NOT-EXIST in thread #<SB-THREAD:THREAD tid=197928 "main thread" RUNNING
                                              {12003D8003}>:
  The name "ORG.LISPBUILDS.NIX/DATABASE/SQLITE" does not designate any package.
...

```
