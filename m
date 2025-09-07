From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sun, 07 Sep 2025 20:46:40 +0000
Message-ID: <440271.c3264031884@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3264031884
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just got back to Paris from NixCon and I noticed that the check

https://github.com/NixOS/nixpkgs/blob/84e2411f0932b02e90dfce8d476fe05c53f4df3e/pkgs/by-name/fl/flac/package.nix#L13

now throws an error on LoongArch (and therefore also on RISC-V) instead of evaluating to false. The error message suggests that the assertion

https://github.com/NixOS/nixpkgs/blob/84e2411f0932b02e90dfce8d476fe05c53f4df3e/pkgs/development/compilers/ghc/9.6.3-binary.nix#L213

failed. This is also reproducible in `nix repl` with the system set to `loongarch64-linux`. Could you please take a look to see how to fix this?
