From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Tue, 25 Aug 2026 19:19:11 +0000
Message-ID: <544495.c5415499229@nixpkgs.nixlore.dev>
In-Reply-To: <544495@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#issuecomment-5415499229
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on both points - closing in favour of #524570, which is the better fix (the tree-wide default bump makes this per-rust pin unnecessary, and my own reasoning here already noted the coordinated bump as the alternative I should have checked for first).

Apologies for the review-request spam - that was my error, not intentional; I opened this without checking what the CLI ended up requesting. Sorry for the noise, and thanks for the quick redirect.

Leaving the symptom documented here for anyone searching, since it is not obvious from the error alone:

`rustc-LLVM ERROR: Cannot select: intrinsic %llvm.x86.avx512.vpdpwssd.512` compiling surrealdb's `diskann-vector` at `opt-level = 3` on x86_64-linux is nixpkgs' rustc being built against LLVM 21 while upstream Rust >= 1.96 is built against LLVM 22 (rustc codegen emits `llvm.experimental.vector.partial.reduce.add`, which LLVM 22 lowers and LLVM 21 cannot instruction-select). Same rustc source compiles clean with the official toolchain. #524570 fixes it; until then a rustc 1.95 toolchain also avoids it, since that codegen does not emit the intrinsic. Related: #537113, and the `lib.versionOlder rustc.llvm.version "22"` workarounds in vectorchord and mistral-rs, which #524570 should let us drop.
