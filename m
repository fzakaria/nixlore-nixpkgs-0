From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: fix iperf2 cross compilation
Date: Wed, 22 Apr 2026 16:09:59 +0000
Message-ID: <501406.c4297905130@nixpkgs.nixlore.dev>
In-Reply-To: <501406@nixpkgs.nixlore.dev>
References: <501406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501406#issuecomment-4297905130
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rosscarter154 for catching this and putting up the fix!

You're right — the `makeFlags = [ "AR:=$(AR)" ];` was originally added by @nickcao in #206343 to fix cross compilation, and it was accidentally removed when the package was modernized in 34ae57af26dfa8e97276a56b481fd838bf27c09e. Sorry about the delay getting this reviewed.

I've tested both native and cross compilation and confirmed the fix:

- `nix build .#iperf2` — **passes** (iperf version 2.2.1)
- `nix build .#pkgsCross.aarch64-multiplatform.iperf2` — **passes** (produces aarch64 ELF binary)
- `nix build .#pkgsCross.riscv64.iperf2` — **passes** (produces RISC-V 64 ELF binary)
- Confirmed the regression on current master — cross build fails with `ar: command not found` because the Makefile hardcodes `ar` instead of respecting `$(AR)`

I also sent a small PR into your branch (https://github.com/rosscarter154/nixpkgs/pull/1) adding `mainProgram = "iperf2";` to the meta block, since the binary gets renamed from `iperf` to `iperf2` in `postInstall` and it's good practice to set this explicitly (iperf3 already does `mainProgram = "iperf3";`). Feel free to merge or ignore it.

For backporting to 25.11 — once this merges you can add the label `backport staging-25.11` and the backport bot should handle it.
