From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devenv: 1.11.2 -> 2.0
Date: Wed, 04 Mar 2026 06:04:51 +0000
Message-ID: <496385.rc2882007958@nixpkgs.nixlore.dev>
In-Reply-To: <496385.rc2881103933@nixpkgs.nixlore.dev>
References: <496385@nixpkgs.nixlore.dev> <496385.rc2881103933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496385#discussion_r2882007958
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
> @@ -368,6 +368,8 @@ in
>    nix-main-c = callPackage ../src/libmain-c/package.nix { };
>  
>    nix-cmd = callPackage ../src/libcmd/package.nix { };
> +  # used by devenv, needs upstreaming
> +  ${whenAtLeast "2.32pre" "nix-cmd-c"} = callPackage ../src/libcmd-c/package.nix { };

Unfortunately this breaks linter:

```
> - pkgs/by-name/de/devenv: File package.nix at line 43 contains the path expression "../../../tools/package-management/nix/modular/src/libcmd-c/package.nix" which may point outside the directory of that package.
       >   This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
       >   Alternatives include:
       >   - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
       >   - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
       >   - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
       >   - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/de/devenv directory.
       >
```

I'll leave it as it is and try to upstream changes in the following days.
