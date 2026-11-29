From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rustc-wrapper: Enforce -crt-static and link-self-contained=no on dynamic musl
Date: Sun, 29 Nov 2026 15:23:12 +0000
Message-ID: <591914.c7258047599@nixpkgs.nixlore.dev>
In-Reply-To: <591914@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914#issuecomment-7258047599
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we unconditionally pass `link-self-contained=no`? That doesn't seem like something we ever want to happen.

Probably yes for musl. Even when linking statically we would want to use `libc.a` and the startfiles from `pkgs.musl` instead of the copy vendored by rustc (and those files could be deleted from the rustc package). There's some non-trivial logic in https://github.com/rust-lang/rust/blob/main/compiler/rustc_codegen_ssa/src/back/link.rs which suggests we do need the parameter even if we delete the self-contained runtime from the rustc package.

WASM targets also use this feature (https://github.com/rust-lang/rust/blob/1.100.0/compiler/rustc_target/src/spec/base/wasm.rs#L80-L85), so passing `link-self-contained=no` on all targets might break something there.

Passing `link-self-contained=no` should have no effect on glibc/freebsd/darwin targets, as it is the default there already, and those targets don't ship any self-contained runtime.
