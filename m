From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: use finalAttrs, drop deprecated options
Date: Sat, 07 Nov 2026 23:31:43 +0000
Message-ID: <584305.rc4504161120@nixpkgs.nixlore.dev>
In-Reply-To: <584305.patch.3f3fd905853a@nixpkgs.nixlore.dev>
References: <584305@nixpkgs.nixlore.dev> <584305.patch.3f3fd905853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584305#discussion_r4504161120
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

this will support overrides 

```suggestion
    wrapper = callPackage ./wrapper.nix { micro = finalAttrs.finalPackage; };
```
