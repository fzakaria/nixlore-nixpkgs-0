From: "raphaelvigee" <raphaelvigee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_21 (21.1.8) built with gcc 16.2: clang emits undefined STT_SECTION symbols, lld fails with empty-name `undefined symbol`
Date: Mon, 19 Oct 2026 05:19:13 +0000
Message-ID: <575843.c6260254889@nixpkgs.nixlore.dev>
In-Reply-To: <575843@nixpkgs.nixlore.dev>
References: <575843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575843#issuecomment-6260254889
X-GitHub-Login: raphaelvigee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction after more bisecting, so this does not send anyone down the wrong path:

- `clang` itself is **not** reproducing it. With the exact invocation of the failing build (`-O3 -ffunction-sections -fdata-sections -fPIC -g -gdwarf-4 -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -m64 --target=x86_64-unknown-linux-gnu -std=c11 … -ffile-prefix-map=…`), captured with `CC_ENABLE_DEBUG_OUTPUT=1`, the same `obj.c` comes out clean on the bad revision: 0 undefined section symbols, three runs in a row, with and without the `kache` compiler wrapper the build uses, and a full `cargo build` of `aws-lc-sys` 0.46.0 in the same workspace on the same runner gives 0 bad objects out of 377.
- The bad objects differ from clean `clang -c` output in shape, not just in the undefined entries: they carry a section symbol for **every** section (`.comment`, `.llvm_addrsig`, `.eh_frame`, `.debug_info`, the empty `.text`), 53 instead of 48, and the locals are reordered. That is what a relocatable link produces, which makes this look like the `ld.lld -r` defect in #571232 (section symbols written with `SHN_UNDEF` when lld is built with gcc 16, fixed by #568680) rather than a clang/MC bug. `DW_AT_producer` still says `clang version 21.1.8`, which `-r` preserves.
- What performs that relocatable link inside our full build is not identified yet; it only happens in the complete multi-crate `cargo build`, not when the crate is built alone. I will update here if I find it. If #568680 reaching nixpkgs-unstable makes it go away, this can be closed as a duplicate of #571232.
