From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sat, 21 Feb 2026 16:35:19 +0000
Message-ID: <463720.c3939061321@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3939061321
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprised this is necessary since the examples.nix entry sets useLLVM = true… it should use LLD by default.

`-C linker=wasm-ld` asks rustc to use `wasm-ld` binary, which is not in $PATH and has to be provided through `buildPackages.rustc.llvmPackages.lld`

In the meantime, I managed to successfully package multiple [zellij](https://zellij.dev/) plugins
