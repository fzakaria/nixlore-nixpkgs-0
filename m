From: "alekseysidorov" <alekseysidorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: fix cross-compilation by using host python
Date: Tue, 19 Aug 2025 10:17:58 +0000
Message-ID: <431462.c3200139272@nixpkgs.nixlore.dev>
In-Reply-To: <431462@nixpkgs.nixlore.dev>
References: <431462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431462#issuecomment-3200139272
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did this fix for risc64 cross compilation target. Just try to build

nix-build -A pkgsCross.riscv64.emscripten

Emscripten is a host toolchain (it runs on the build machine and produces Wasm), so all its Python entrypoints must use a host interpreter. In the current packaging, patchShebangs/propagation picks up the target Python, which is not executable on the host during cross builds

By the way, I don't have a powerful enough hardware to compile nixpkgs natively, so I use a cross compiler.
