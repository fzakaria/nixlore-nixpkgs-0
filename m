From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 12:23:27 +0000
Message-ID: <437197.rc2321915840@nixpkgs.nixlore.dev>
In-Reply-To: <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2321915840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11476,6 +11476,8 @@ with pkgs;
>    emacs-nox = emacs30-nox;
>    emacs-pgtk = emacs30-pgtk;
>  
> +  emacsPackages = recurseIntoAttrs emacs.pkgs;

```suggestion
  emacsPackages = dontRecurseIntoAttrs emacs.pkgs;
```

We don't want to build it, yet, because of https://github.com/NixOS/nixpkgs/pull/437197/files#r2302378513, which says:

> `emacs.pkgs` is not built on hydra for now. We may decide to build them on hydra in the future, especially if [this issue](https://github.com/NixOS/nixpkgs/issues/324912) is fixed.
