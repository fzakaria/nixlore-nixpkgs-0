From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.wasi32.buildPackages.rustc
Date: Fri, 21 Nov 2025 09:31:40 +0000
Message-ID: <463589.c3562161293@nixpkgs.nixlore.dev>
In-Reply-To: <463589@nixpkgs.nixlore.dev>
References: <463589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463589#issuecomment-3562161293
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://doc.rust-lang.org/nightly/rustc/platform-support/wasm32-wasip1.html#building-the-target

> To build this target first acquire a copy of [wasi-sdk](https://github.com/WebAssembly/wasi-sdk/). At this time version 22 is the minimum needed.
> 
> Next configure the WASI_SDK_PATH environment variable to point to where this is installed. For example:
> 
> `export WASI_SDK_PATH=/path/to/wasi-sdk-22.0`
> 
> Next be sure to enable LLD when building Rust from source as LLVM's wasm-ld driver for LLD is required when linking WebAssembly code together. Rust's build system will automatically pick up any necessary binaries and programs from WASI_SDK_PATH.

Seems like we'll need wasi-sdk after all

Edit: wasi-libc is already packaged at least: https://github.com/NixOS/nixpkgs/blob/0ec0d58f82d5caa6fdaf6ab3dad8e0d4d21003a0/pkgs/by-name/wa/wasilibc/package.nix
Edit again: wasi-sdk is mostly just wasi-libc? I'm confused, I'll test some stuff
