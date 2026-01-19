From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined.nix: use 'lib' independent of 'currentSystem'
Date: Mon, 19 Jan 2026 14:49:47 +0000
Message-ID: <477127.c3768702379@nixpkgs.nixlore.dev>
In-Reply-To: <477127@nixpkgs.nixlore.dev>
References: <477127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477127#issuecomment-3768702379
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my flake is trying to:
```
graphical-iso = (nixpkgs.legacyPackages."x86_64-linux".callPackage "${nixpkgs}/nixos/release-combined.nix" {
  nixpkgs = {
    inherit shortRev rev revCount;
  };
}).;
```

This is fine in theory: `nixos.iso_graphical.x86_64-linux` should be independent of the current system.

However, the `nixos` in this expression is created with `removeMaintainers`, which uses `pkgs.lib.mapAttrs` - and here `pkgs = import ./.. { };`, i.e. it calls `/default.nix` without parameters, which imports `pkgs/top-level/impure.nix`, which defaults `localSystem` to `builtins.currentSystem` and calls `pkgs/top-level/default.nix`, and then further down the line (quite deep into the trace) something touches that `localSystem`. I haven't completely traced through why this isn't "more lazy", but it does not seem entirely surprising to me.

for `release-combined` it doesn't seem too strange to use this 'standalone' `lib` instead of going though all the `pkgs` machinery - especially since it's already used at the top for the default value of `outPath`.
