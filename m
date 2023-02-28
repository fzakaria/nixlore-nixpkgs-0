From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arrayfire: add OpenCL libs
Date: Tue, 28 Feb 2023 16:27:50 +0000
Message-ID: <71487.c1448481334@nixpkgs.nixlore.dev>
In-Reply-To: <71487@nixpkgs.nixlore.dev>
References: <71487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71487#issuecomment-1448481334
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @hrhino who updates the library to 3.7.3
cc @umar456 see if upstream can help

Sorry for the noise if I am too verbose. I am just hoping we can have a better support of `arrayfire`.

For now, I am using the pre-compiled packages from upstream. Everything works fine on nixos if one sets LD_LIBRARY_PATH properly.
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.gcc.stdenv.mkDerivation {
    name = "sample";
    buildInputs = with pkgs; [
        openssl
        pkg-config
        cmake
        gcc
        autoconf
        automake
        ninja
        gnumake
        llvmPackages_latest.clang
        llvmPackages_latest.libclang
        llvmPackages_latest.libclang.lib
        llvmPackages_latest.llvm
        llvmPackages_latest.lld
    ];
    shellHook = ''
        export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$AF_PATH/lib64
        export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(nix eval --raw nixpkgs#llvmPackages_latest.libclang.lib)/lib
        export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$(nix eval --raw nixpkgs#stdenv.cc.cc.lib)/lib
    '';
}
```
