From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 18:39:06 +0000
Message-ID: <434501.rc2280979551@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939742@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280979551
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

In this case it actually would, as `postgresqlPackages` is only not added to search because it is just a repeat of `postgresql17Packages`, and if those no longer exist, it would be found in search.
