From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sun, 15 Mar 2026 12:35:51 +0000
Message-ID: <463720.c4062906580@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-4062906580
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the packages need to provide these three lines to work
> 
> ```nix
> cargoBuildFlags = [ "--target wasm32-wasip1" ];
> env.RUSTFLAGS = "-C linker=wasm-ld";
> nativeBuildInputs = [ buildPackages.lld ];
> ```

@PerchunPak I did not have to provide `cargoBuildFlags = [ "--target wasm32-wasip1" ];` on #500048, it just worked.
I did have to fix the linker tho. I also tried to set the linker to `${stdenv.cc}/bin/wasm32-unknown-wasi-ld` and `${stdenv.cc}/bin/wasm32-unknown-wasi-ld.lld`, but compilation failed with that.

For a permanent fix, the offending lines are probably these ones, however I'm not sure what to change it to:
https://github.com/NixOS/nixpkgs/blob/28713d9f7c9506f6be1a46e425944e251e5bb3b5/pkgs/development/compilers/rust/rustc.nix#L214-L216
But I'd argue this should be handled in a separate PR as it'll likely need to go into the staging branch.
