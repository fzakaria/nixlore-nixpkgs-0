From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:26:25 +0000
Message-ID: <434501.rc2280941561@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939107@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280941561
X-GitHub-Login: jopejoe1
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

`emacsPackages` is behind `config.allowAliases`, which does not seem like something that should appear in search.
