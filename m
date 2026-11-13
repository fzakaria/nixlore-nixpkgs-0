From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.withCFlags: Passes unsupported arguments to bootstrapped gcc
Date: Fri, 13 Nov 2026 16:23:48 +0000
Message-ID: <587730.c6858691933@nixpkgs.nixlore.dev>
In-Reply-To: <587730@nixpkgs.nixlore.dev>
References: <587730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587730#issuecomment-6858691933
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, use `config.replaceStdenv` instead of an overlay. `pkgs/stdenv/default.nix` deliberately removes replaceStdenv from the bootstrap stages and applies it only in an extra stage added at the end:

Junk code:
```nix
import <nixpkgs> {
  config.replaceStdenv = { pkgs }: pkgs.withCFlags [ "-flto" ] pkgs.stdenv;
}
```
With that `replaceStdenv`, `stdenv.cc` has the same `outPath` as vanilla, so the bootstrap isn't rebuilt, and hello does get `NIX_CFLAGS_COMPILE = " -flto"` and a new `drvPath`. However, if you try that, it *also* doesn't work. But that's because of LTO needing LTO-aware tools.

So less junk code.
```nix
import <nixpkgs> {
  config.replaceStdenv =
    { pkgs }:
    let
      inherit (pkgs) lib stdenv stdenvAdapters;
      gccTool = lib.getExe' stdenv.cc.cc;
      withLtoTools = stdenvAdapters.overrideMkDerivationArgs (args: {
        preConfigure = ''
          export AR=${gccTool "gcc-ar"}
          export RANLIB=${gccTool "gcc-ranlib"}
          export NM=${gccTool "gcc-nm"}
        '' + args.preConfigure or "";
      });
    in
    lib.pipe stdenv [
      (stdenvAdapters.withCFlags [ "-flto" ])
      withLtoTools
    ];
  }
```
Note that this *still* doesn't work for cross. To do *that*, you need something like this:
```nix
let
  ltoStdenv =
    { lib, stdenvAdapters, ... }:
    stdenv:
    let
      gccTool = name: lib.getExe' stdenv.cc.cc "${stdenv.cc.targetPrefix}gcc-${name}";
      withLtoTools = stdenvAdapters.overrideMkDerivationArgs (args: {
        preConfigure = ''
          export AR=${gccTool "ar"}
          export RANLIB=${gccTool "ranlib"}
          export NM=${gccTool "nm"}
        '' + args.preConfigure or "";
      });
    in
    lib.pipe stdenv [
      (stdenvAdapters.withCFlags [ "-flto" ])
      withLtoTools
    ];
in
import <nixpkgs> {
  config = {
    replaceStdenv = { pkgs }: ltoStdenv pkgs pkgs.stdenv;
    replaceCrossStdenv = { buildPackages, baseStdenv }: ltoStdenv buildPackages baseStdenv;
  };
}
```
Bottom line is that replacing the stdenv is complicated and there are lots of scenarios!

----

Oh, and we're not even getting into LLVM vs. GCC. Let's look at that...
```nix
ltoStdenv =
  { lib, stdenvAdapters, ... }:
  stdenv:
  let
    inherit (stdenv) cc;
    gccTool = name: lib.getExe' cc.cc "${cc.targetPrefix}gcc-${name}";
    # Note that this has to be decided per derivation, because inspecting 
    # cc while the stdenv is being built will recurse infinitely in cross.
    useArchiveTools =
      # llvm-ar and lld read bitcode natively
      if cc.bintools.isLLVM then
        ""
      else if cc.isGNU then
        ''
          export AR=${gccTool "ar"}
          export RANLIB=${gccTool "ranlib"}
          export NM=${gccTool "nm"}
        ''
      else
        throw "ltoStdenv: ${cc.name} with ${cc.bintools.name} needs the LLVMgold plugin; use LLVM bintools";
    withArchiveTools = stdenvAdapters.overrideMkDerivationArgs (args: {
      preConfigure = useArchiveTools + args.preConfigure or "";
    });
  in
  lib.pipe stdenv [
    (stdenvAdapters.withCFlags [ "-flto" ])
    withArchiveTools
  ];
```
It's super complicated!
