From: "raphaelvigee" <raphaelvigee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_21 (21.1.8) built with gcc 16.2: clang emits undefined STT_SECTION symbols, lld fails with empty-name `undefined symbol`
Date: Mon, 19 Oct 2026 06:36:52 +0000
Message-ID: <575843.c6261257782@nixpkgs.nixlore.dev>
In-Reply-To: <575843@nixpkgs.nixlore.dev>
References: <575843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575843#issuecomment-6261257782
X-GitHub-Login: raphaelvigee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing the loop on where the relocatable link comes from: it is zig's.

Every `zig cc -c` finishes with an `ld.lld -r` over the object clang just produced — `zig build-obj --verbose-link` shows it:
```
ld.lld -r --error-limit=0 -mllvm -float-abi=hard --build-id=none --image-base=16777216 --eh-frame-hdr -znow -m elf_x86_64 -static -o <out.o> <clang tmp object>
```
and nixpkgs' `zig` is built against nixpkgs' `lld`, so the gcc-16 miscompile from #571232 reaches every C object compiled through `zig cc` (here via `cargo zigbuild`) on `x86_64-linux`, not only explicit `ld.lld -r` invocations. The objects have exactly that shape (a section symbol for every section, `.comment` and `.llvm_addrsig` included, locals reordered), and the same `zig cc` on `aarch64-darwin`, whose lld is built by clang, gives the same shape with every section symbol defined. Bare clang on the bad revision is clean, as noted above.

So this is a duplicate of #571232; #568680 fixes it once `zig` is rebuilt against the fixed `lld`. Happy for it to be closed as such.
