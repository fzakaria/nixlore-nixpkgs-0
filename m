From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Thu, 16 Oct 2025 11:11:05 +0000
Message-ID: <447492.c3410353370@nixpkgs.nixlore.dev>
In-Reply-To: <447492@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#issuecomment-3410353370
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the use of `__splicedPackages` just to make `buildPackages` work properly within the scope?
> 
> We have `pkgs/os-specific/cygwin/newlib-cygwin/default.nix` which uses `buildPackages`, but it doesn't need anything from the cygwin scope.

The `pkgs = __splicedPackages;` is for direct usages like 
```
        poppler = callPackage ../development/libraries/poppler {
          lcms = pkgs.lcms2;
```
(That's from `qt5-packages.nix`)

Remember the pkgs assignment is only in a let, it won't become a part of the scope

Usually in the files themselves you put the deps directly in the function arguments without getting them from `pkgs` so you get the spliced version, but in the files where a scope is made there can often be many deps used in callPackage arguments so the func args can become large

Since I used args a few times in the previous message I should clarify that `callPackage` takes a function with args `({X, Y}: X y)` and args to the function `{ Y = "y"; }`
