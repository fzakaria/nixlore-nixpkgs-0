From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 21:28:55 +0000
Message-ID: <434501.rc2281027352@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939742@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2281027352
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -3,13 +3,9 @@
> [...]
> -  # Enable recursion into attribute sets that nix-env normally doesn't look into
> -  # so that we can get a more complete picture of the available packages for the
> -  # purposes of the index.
> +  # Remove Packages sets that we don't want to have appear on search.nixos.org and the index.
>    packageOverrides =
> -    super:
> -    with super;
> -    lib.mapAttrs (_: set: recurseIntoAttrs set) {

This actually does not use the nix defined by Hydra, but its independently declared one: https://github.com/NixOS/nixpkgs/blob/e4f28529650e163574f78bd309150fccba09b15d/pkgs/top-level/make-tarball.nix#L23
