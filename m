From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: use finalAttrs, drop deprecated options
Date: Sun, 08 Nov 2026 00:58:02 +0000
Message-ID: <584305.rc4504411471@nixpkgs.nixlore.dev>
In-Reply-To: <584305.rc4504161120@nixpkgs.nixlore.dev>
References: <584305@nixpkgs.nixlore.dev> <584305.rc4504161120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584305#discussion_r4504411471
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
> @@ -4,100 +4,84 @@
> [...]
> -      };
> -      wrapper = callPackage ./wrapper.nix { micro = self; };
> +  passthru = {
> +    tests = lib.packagesFromDirectoryRecursive {
> +      inherit callPackage;
> +      directory = ./tests;
>      };
> +    wrapper = callPackage ./wrapper.nix { };

`(micro.overrideAttrs {...}).wrapper`
