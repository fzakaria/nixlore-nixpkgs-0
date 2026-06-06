From: "dsalaza4" <dsalaza4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Sat, 06 Jun 2026 23:12:18 +0000
Message-ID: <527683.c4640743057@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4640743057
X-GitHub-Login: dsalaza4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll have a look at the darwin build issue today.

Hi @niklaskorz 

I tested it a little and it seems like the fix is doing `RUSTFLAGS = "-C code-model=large";` instead of `NIX_CFLAGS_LINK = "-ld64";`.

Validated on my `aarch64-darwin` machine with `nix-build ~/nixpkgs -A zed-editor`.

This happens because the binary exceeds ARM64 128MB branch range limit. `-C code-model=large` makes LLVM use absolute 64-bit addressing instead of relative branch instructions, so there's no range limit.

I can push the fix if you guys are OK with it.
