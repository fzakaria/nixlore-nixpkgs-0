From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Sun, 16 Aug 2026 17:42:07 +0000
Message-ID: <474177.c5308776968@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-5308776968
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: I filed a friendly heads-up upstream about the riscv64 build failure, since it's an upstream limitation rather than a packaging issue — apache/trafficserver#13555.

It documents the `ink_queue.h` `#error "unsupported processor"` (no lock-free 128-bit CAS on riscv64 + no riscv pointer-tagging case) and offers to test any patch on real RISC-V hardware. Nothing needed on the Nixpkgs side — the package already declares `badPlatforms = lib.platforms.riscv`; if/when upstream adds RISC-V support we can just drop that line.
