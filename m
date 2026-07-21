From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Tue, 21 Jul 2026 00:40:06 +0000
Message-ID: <543347.rc3618570758@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3610176554@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3610176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3618570758
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b4/b4/package.nix b/pkgs/by-name/b4/b4/package.nix
> @@ -31,6 +32,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      textual
>    ];
>  
> +  passthru = {
> +    src-misc = fetchgit {
> +      url = "https://git.kernel.org/pub/scm/utils/b4/b4.git";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-NjYL3RKQpjDkU98qbXyl/cvLTJYVAfIowm8E2Rg8AgI=";

Weird this works for me.
```
> nix build .#emacs.pkgs.b4-review-mode --print-out-paths
warning: Git tree '/home/fmzakari/code/github.com/NixOS/nixpkgs' is dirty
/nix/store/pa09f51miw9xhadyd05nnl978q1ggx33-emacs-b4-review-mode-0.15.2
```
