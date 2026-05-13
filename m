From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.helix
Date: Wed, 13 May 2026 19:50:21 +0000
Message-ID: <519240.c4444696245@nixpkgs.nixlore.dev>
In-Reply-To: <519240@nixpkgs.nixlore.dev>
References: <519240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519240#issuecomment-4444696245
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

am also seeing this. 

These `cc-rs` cross compilation bugs seem to show up every year or so, for large projects with complex dependencies.  Changes get made to the rust build env variables, but they always seem to get reverted in one way or another.

the following builds (from the root of the nixpkgs repo):

```
let
  pkgs = import ./. { };
  cross = pkgs.pkgsCross.aarch64-multiplatform;

  helix-unwrapped = cross.helix-unwrapped.overrideAttrs (oldAttrs: {
    env = (oldAttrs.env or { }) // {
      # cc-rs checks these mixed-case variables for native build-script C code.
      # Without them it falls back to CC, which is the aarch64 target compiler.
      CC_x86_64_unknown_linux_gnu = "${pkgs.stdenv.cc}/bin/cc";
      CXX_x86_64_unknown_linux_gnu = "${pkgs.stdenv.cc}/bin/c++";
      HOST_CC = "${pkgs.stdenv.cc}/bin/cc";
      HOST_CXX = "${pkgs.stdenv.cc}/bin/c++";
    };
  });
in

cross.helix.override {
  inherit helix-unwrapped;
}
```
