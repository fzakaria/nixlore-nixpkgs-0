From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenvAdapters.withCFlags: Passes unsupported arguments to bootstrapped gcc
Date: Fri, 13 Nov 2026 16:16:11 +0000
Message-ID: <587730.c6858518276@nixpkgs.nixlore.dev>
In-Reply-To: <587730@nixpkgs.nixlore.dev>
References: <587730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587730#issuecomment-6858518276
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv adapters aren't really made for overlaying onto the entire package set. They are generally for more targeted uses like if you want to build a package with Mold or Wild easily, or use a different C compiler. Then you just do something like:
```nix
{ system, }:
let
  pkgs = import <nixpkgs> { inherit system; };
  inherit (pkgs) callPackage stdenvAdapters stdenv;
in
callPackage ./my-really-cool-project.nix {
  stdenv = stdenvAdapters.useWildLinker stdenv;
}
```
Overlaying the entire package set is not really supported because it's pretty uncontrolled.
