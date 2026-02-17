From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Tue, 17 Feb 2026 08:53:33 +0000
Message-ID: <463720.c3913159625@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3913159625
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR. I applied the changes and got a minimal WASI Rust package working.
Here's an MRE that builds a simple Rust "Hello World" targeting wasm, and I was able to run the resulting binary successfully with wasmtime.

Save the following contents in `default.nix`:

```nix
let
  nixpkgs = fetchTarball "https://github.com/diogotcorreia/nixpkgs/archive/refs/heads/rustc-wasi.tar.gz";
  pkgs = import nixpkgs { };

  src = pkgs.writeText "sample.rs" ''
    fn main() {
      println!("Hello World!");
    }
  '';

  package =
    { runCommand, rustc, lld, }:
    runCommand "sample"
      { nativeBuildInputs = [ rustc lld ]; }
      ''
        mkdir $out
        rustc ${src} --target wasm32-wasip1 -o $out/sample.wasm
      '';
in
pkgs.pkgsCross.wasi32.callPackage package { }
```

Then build and run it:

```bash
$ nix-build
$ wasmtime ./result/sample.wasm
Hello World!
```
