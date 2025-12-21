From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sun, 21 Dec 2025 01:30:22 +0000
Message-ID: <463900.rc2637481722@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2637258319@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2637258319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637481722
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -549,7 +499,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>              }
>            ))
>            // {
> -            inherit (super.llvmPackages) override;
> +            inherit (super."llvmPackages_${llvmVersion}") override;
>            };

> Assuming we do want these .overrideScopes to be applied post‐.override, per https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455560268, I believe that what we’ll want to do here is define a function like `overrideLlvmPackagesScope = llvmPackages: f: lib.makeOverridable (lib.mirrorFunctionArgs llvmPackages.override (args: (llvmPackages.override args).overrideScope f));`.

I tried this, but it didn’t work.

```
$ nix repl -f . --debugger --ignore-try
Lix 2.93.3
Type :? for help.
error: attribute 'compiler-rt' missing
       at /Users/reckenrode/Developer/nixpkgs/pkgs/stdenv/darwin/default.nix:260:55:
          259|   llvmLibrariesPackages = prevStage: {
          260|     inherit (prevStage."llvmPackages_${llvmVersion}") compiler-rt libcxx;
             |                                                       ^
          261|   };

Added 35 variables.
nix-repl> prevStage.llvmPackages_21
{
  __functionArgs = { ... };
  __functor = «lambda __functor @ /Users/reckenrode/Developer/nixpkgs/lib/trivial.nix:1018:17»;
}

nix-repl> prevStage.llvmPackages_21.__functionArgs
{
  bootBintools = true;
  bootBintoolsNoLibc = true;
  buildPackages = false;
  callPackage = false;
  generateSplicesForMkScope = false;
  lib = false;
  llvmVersions = true;
  patchesFn = true;
  pkgs = false;
  stdenv = false;
  stdenvAdapters = false;
  targetPackages = false;
}
```

>  If this results in a measurable eval perf impact, then I think `overrideLlvmPackagesScope = llvmPackages: f: llvmPackages.overrideScope f // { override = g: overrideLlvmPackagesScope (llvmPackages.override g) f; };` would avoid that at the expense of being less pleasant, but it probably isn’t necessary.

This worked though.
