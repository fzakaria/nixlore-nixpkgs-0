From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document pkgs.callPackage and friends
Date: Sat, 10 Oct 2026 13:36:12 +0000
Message-ID: <506597.rc4237792098@nixpkgs.nixlore.dev>
In-Reply-To: <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
References: <506597@nixpkgs.nixlore.dev> <506597.patch.6e2fc8cecd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506597#discussion_r4237792098
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -116,10 +116,99 @@ in
>    # We use `callPackage' to be able to omit function arguments that can be
>    # obtained from `pkgs` or `buildPackages`.
>    # Use `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
> +  /**
> +    Partially parametrized form of [`lib.callPackageWith`](#function-library-lib.customisation.callPackageWith) with `autoArgs` set to a spliced package set. See its documentation for details.

This is a rather frustrating sentence for our readers. Its is very lengthy and redirects to a different place, without saying much, it states implementation not behavior. 
Use present tense to only describe what the function does. Usually we do not need a cross reference. 


```suggestion
Calls a package function with its arguments filled in from the package set for the current build/host target combination.
Arguments in `args` take precedence, and the result is overridable through `.override`.
```
