From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 12:34:54 +0000
Message-ID: <437197.rc2321958839@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2321915840@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2321915840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2321958839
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

```
nix-repl> emacs.pkgs.recurseForDerivations
true
```

This currently has it set to true, so we either need `dontRecurseIntoAttrs` here or we'd need to remove it where it is set.

But I think it's a good idea to have it *explicitly* disabled in all-packages. This gives us better visibility that this is explicitly disabled for a reason.
