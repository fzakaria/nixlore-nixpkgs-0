From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:24:57 +0000
Message-ID: <434501.rc2280941004@nixpkgs.nixlore.dev>
In-Reply-To: <434501.patch.04948a4253fe@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.patch.04948a4253fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280941004
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -3,41 +3,9 @@
> [...]
> -      # least by name) as haskellPackages.
> -      haskell = super.haskell // {
> -        compiler = recurseIntoAttrs super.haskell.compiler;
> -      };
> -
> -      # emacsPackages is an alias for emacs.pkgs
> -      # Re-introduce emacsPackages here so that emacs.pkgs can be searched.
> -      emacsPackages = emacs.pkgs;

with this, emacs packages won't show up in search anymore.
