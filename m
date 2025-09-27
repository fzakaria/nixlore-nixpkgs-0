From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sat, 27 Sep 2025 03:56:45 +0000
Message-ID: <445674.rc2383819654@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2383819654
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,35 +1,56 @@
> [...]
> +      indirect = builtins.concatLists (map getAllDependenciesOfPkg direct);
> +    in
> +    lib.unique (direct ++ indirect);
> +  dependencies = getAllDependenciesOfPkg cask;
> +  load-path-mod = builtins.concatStringsSep "\n" (
> +    map (
> +      x:
> +      "(add-to-list 'load-path \\\"${x.outPath}/share/emacs/site-lisp/elpa/${x.pname}-${x.version}/\\\")"

```suggestion
      "(add-to-list 'load-path \\\"${x}/share/emacs/site-lisp/elpa/${x.ename}-${x.melpaVersion or x.version}\\\")"
```
          
    

Note that the trailing / is removed
