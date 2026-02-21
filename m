From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sat, 21 Feb 2026 16:31:54 +0000
Message-ID: <463720.c3939057095@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3939057095
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   cargoBuildFlags = [ "--target wasm32-wasip1" ];
> ```

This should be fixed with a `rust.rustcTarget` entry in lib/system/examples.nix.

> ```nix
>   nativeBuildInputs = [ pkgs'.buildPackages.rustc.llvmPackages.lld ];
> ```

Surprised this is necessary since the examples.nix entry sets useLLVM = true… it should use LLD by default.
