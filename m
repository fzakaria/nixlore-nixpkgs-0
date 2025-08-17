From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 18:32:48 +0000
Message-ID: <434501.rc2280977804@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939107@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280977804
X-GitHub-Login: sternenseemann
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

It has been intentionally moved there. `emacsPackages` in search is a workaround so that the package set gets indexed in search *at all* since it is impossible to get search to index `emacs.pkgs`. We do need this unless `nix-env`/search.nixos.org is sufficiently adapted.
