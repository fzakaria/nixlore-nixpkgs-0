From: "backspace-phill" <backspace-phill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gram: Add dependencies required for extension compilation
Date: Fri, 28 Aug 2026 16:55:14 +0000
Message-ID: <555055.c5455316558@nixpkgs.nixlore.dev>
In-Reply-To: <555055@nixpkgs.nixlore.dev>
References: <555055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555055#issuecomment-5455316558
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I don't think that that is a bug. If we were to do this you'd need the full compile dependencies all the time. For running the extensions themselves gram has the runtime builtin.

I'd just recommend you use a nix shell or a flake when you want to compile your extensions like this one:
```nix
{
  pkgs ? import <nixpkgs> { },
}:
let
  fenix = import (fetchTarball {
    url = "https://github.com/nix-community/fenix/archive/main.tar.gz";
  }) { };
  extension-toolchain =
    with fenix;
    combine [
      stable.rustc
      stable.cargo
      targets.wasm32-wasip2.stable.rust-std
    ];
in
pkgs.mkShell {
  packages = with pkgs; [
    extension-toolchain
    clang
  ];
}
```
