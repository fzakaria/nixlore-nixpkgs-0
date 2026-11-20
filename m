From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: use real directories in the fastCross
Date: Fri, 20 Nov 2026 00:58:01 +0000
Message-ID: <579217.c7026970793@nixpkgs.nixlore.dev>
In-Reply-To: <579217@nixpkgs.nixlore.dev>
References: <579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579217#issuecomment-7026970793
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.riscv64.pkgsMusl.rustc` builds,
which looks like a progress for https://github.com/NixOS/nixpkgs/pull/208169
and https://github.com/rust-lang/rust/issues/111700

That issue mentions `riscv64gc` specifically, where:
- `g` stands for General-Purpose
- and `c` stands for Compressed instructions

Not sure if the difference matters here.

> [nix-shell:~/.cache/nixpkgs-review/pr-579217-4]$ file /nix/store/ffvixqf3svcpw0x906khw0i6vdgg029v-rustc-riscv64-unknown-linux-musl-1.99.1/bin/rustc
> /nix/store/ffvixqf3svcpw0x906khw0i6vdgg029v-rustc-riscv64-unknown-linux-musl-1.99.1/bin/rustc: ELF 64-bit LSB pie executable, UCB RISC-V, RVC, double-float ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/wwm73n9697i0xq5554w6i45a2ap6lgl6-musl-riscv64-unknown-linux-musl-1.2.6/lib/ld-musl-riscv64.so.1, not stripped
