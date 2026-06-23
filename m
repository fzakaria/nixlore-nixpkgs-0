From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf & patchelf: add options to generate relative RPATHs ($ORIGIN)
Date: Tue, 23 Jun 2026 00:35:27 +0000
Message-ID: <534339.c4774439898@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339#issuecomment-4774439898
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be curious to see a least a meaningful chunk of nixpkgs built with this to identify potential issues.

I built a couple.
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  lib = pkgs.lib;

  # Load the modified patchELF setup hook from our workspace
  patchElfHookSource = builtins.readFile ./pkgs/development/tools/misc/patchelf/setup-hook.sh;

  # Helper to override a package to use relative RPATHs for standard patchelf setup hook
  withRelativeRpaths = pkg: pkg.overrideAttrs (old: {
    patchelfRelativeRpaths = true;
    preFixup = (old.preFixup or "") + ''
      echo "=== Injecting relative RPATH patchelf setup hook ==="
      ${patchElfHookSource}
    '';
  });

  # Rebuild auto-patchelf using our workspace python script
  myAutoPatchelf = pkgs.auto-patchelf.overrideAttrs (old: {
    src = ./pkgs/by-name/au/auto-patchelf/source;
  });

  # Rebuild autoPatchelfHook using our workspace setup hook script
  myAutoPatchelfHook = pkgs.makeSetupHook {
    name = "auto-patchelf-hook";
    propagatedBuildInputs = [
      myAutoPatchelf
      pkgs.bintools
    ];
  } ./pkgs/build-support/setup-hooks/auto-patchelf.sh;

  # Helper to override a package that uses autoPatchelfHook
  withAutoPatchelfRelativeRpaths = pkg: (pkg.overrideAttrs (old: {
    autoPatchelfRelativeRpaths = true;
    patchelfRelativeRpaths = true;
  })).overrideScope' (self: super: {
    # Override autoPatchelfHook inside the package scope if it is called from there,
    # or override the nativeBuildInputs directly:
  });

  # A simpler way to inject our modified autoPatchelfHook:
  # Replace autoPatchelfHook in nativeBuildInputs with our custom one,
  # and set autoPatchelfRelativeRpaths = true.
  overrideWithMyAutoPatchelf = pkg: pkg.overrideAttrs (old: {
    autoPatchelfRelativeRpaths = true;
    patchelfRelativeRpaths = true;
    nativeBuildInputs = map (x: if x.name or "" == "auto-patchelf-hook" then myAutoPatchelfHook else x) (old.nativeBuildInputs or []);
  });

  # Define our test packages
  packagesToTest = {
    # Standard patchelf hook packages
    hello = withRelativeRpaths pkgs.hello;
    zlib = withRelativeRpaths pkgs.zlib;
    file = withRelativeRpaths pkgs.file;
    jq = withRelativeRpaths pkgs.jq;
    tmux = withRelativeRpaths pkgs.tmux;
    sqlite = withRelativeRpaths pkgs.sqlite;
    tree = withRelativeRpaths pkgs.tree;
    ripgrep = withRelativeRpaths pkgs.ripgrep;
    htop = withRelativeRpaths pkgs.htop;
    libuv = withRelativeRpaths pkgs.libuv;
    xz = withRelativeRpaths pkgs.xz;
    bzip2 = withRelativeRpaths pkgs.bzip2;
    zstd = withRelativeRpaths pkgs.zstd;
    readline = withRelativeRpaths pkgs.readline;
    libevent = withRelativeRpaths pkgs.libevent;
    curl = withRelativeRpaths pkgs.curl;
    openssl = withRelativeRpaths pkgs.openssl;
    sl = withRelativeRpaths pkgs.sl;

    # autoPatchelfHook packages
    losslessaudiochecker = overrideWithMyAutoPatchelf pkgs.losslessaudiochecker;
    paup-cli = overrideWithMyAutoPatchelf pkgs.paup-cli;
    msedgedriver = overrideWithMyAutoPatchelf pkgs.msedgedriver;
  };
in
pkgs.linkFarm "test-relative-rpaths-farm" (
  lib.mapAttrsToList (name: drv: { inherit name; path = drv; }) packagesToTest
)
```
I commented out many because my poor laptop was burning but that's a good test driver.
```
> nix-build test-relative-rpaths.nix

> patchelf --print-rpath result/hello/bin/hello
$ORIGIN/../../7nbi22pcc92y2fqbkyp7h3srvvklmckb-glibc-2.40-224/lib
```
