From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluent-bit: disable SIMD on riscv64
Date: Sun, 06 Sep 2026 12:21:34 +0000
Message-ID: <560518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`FLB_SIMD=Auto` builds the whole binary with `-march=rv64gcv_zba` when the compiler accepts it, which SIGILLs at startup on rv64gc cores (e.g. SG2042 / Milk-V Pioneer).

## Things done
- [x] Tested on riscv64-linux (cross from x86_64-linux), Milk-V Pioneer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560518
base-commit: af8ad534c6dc23cac562c372e66d81f2bb487b9a
