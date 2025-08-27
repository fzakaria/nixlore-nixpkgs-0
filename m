From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Wed, 27 Aug 2025 00:28:44 +0000
Message-ID: <434501.rc2302473644@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939107@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2302473644
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -10,10 +10,6 @@
>      super:
>      with super;
>      lib.mapAttrs (_: set: recurseIntoAttrs set) {
> -      # emacsPackages is an alias for emacs.pkgs
> -      # Re-introduce emacsPackages here so that emacs.pkgs can be searched.
> -      emacsPackages = emacs.pkgs;
> -

> But `emacs.pkgs` is an attribute on a derivation, so won't be recursed into either. That means the emacs packages are not showing up anywhere this way.
> 
> Also consider:
> 
> ```
> nix-repl> emacsPackages.recurseForDerivations
> error: attribute 'recurseForDerivations' missing
>        at «string»:1:1:
>             1| emacsPackages.recurseForDerivations
>              | ^
> ```

First, we want to keep `emacsPackages` as a deprecated alias of `emacs.pkgs` and remove `emacsPackages` in the future. 

Second, we want `emacsPackages` (`emacs.pkgs` actually) to be shown on search.  And they actually [are](https://github.com/NixOS/nixpkgs/blob/5ece7f4bdc8fba611bb0bee554c9fd7505b66024/pkgs/applications/editors/emacs/make-emacs.nix#L486) shown on search now.

```
nix-repl> emacs.pkgs.recurseForDerivations
true
```
