From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Wed, 28 Oct 2026 10:40:58 +0000
Message-ID: <528088.rc4399574217@nixpkgs.nixlore.dev>
In-Reply-To: <528088.rc4386055173@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev> <528088.rc4386055173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#discussion_r4399574217
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6908,37 +6917,13 @@ with pkgs;
> [...]
> -        generateSplicesForMkScope
> -        pkgsHostTarget
> -        kdePackages
> -        ;
> -      inherit stdenv;
> -    }
> -  );
> +  qt6Packages = recurseIntoAttrs (callPackage ./qt6-packages.nix { });

> Doesn't `callPackage` on a set also create `.override` on the package set?

Correct, is that not good? That allows users to override the top-level arguments `qt6Packages` is defined with. On the PR's branch, `nix eval -f. qt6Packages.override` gives:

```nix
{
  __functionArgs = {
    __splicedPackages = false;
    config = false;
    generateSplicesForMkScope = false;
    kdePackages = false;
    lib = false;
    makeScopeWithSplicing' = false;
    qt6 = false;
  };
  __functor = «lambda __functor @ /home/doron/repos/nixpkgs/lib/customisation.nix:157:21»;
}
```
