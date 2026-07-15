From: "koxu1996" <koxu1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: support aarch64-darwin
Date: Wed, 15 Jul 2026 08:20:26 +0000
Message-ID: <541795.c4978409723@nixpkgs.nixlore.dev>
In-Reply-To: <541795@nixpkgs.nixlore.dev>
References: <541795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541795#issuecomment-4978409723
X-GitHub-Login: koxu1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status note + plan to slim this PR down.

The two `lld` changes here (the `mono` commit, and `env.NIX_CFLAGS_LINK = "-fuse-ld=lld"` in foundationdb) are workarounds for the aarch64-darwin cctools `ld` SIGTRAP (`Trace/BPT trap: 5`, clang exit 133) that is being fixed centrally in #536365 ("ld64: disable hardening again"). That fix is merged into `staging-next` and will reach `master` via #541843.

They are only needed because this PR targets current `master`, where hardening is still enabled and `mono` (a hard build-time dependency of FoundationDB, used for the C# actor compiler) fails to link. I verified that without a working `mono`, foundationdb cannot build at all, so the `mono` fix is a prerequisite here, not optional.

Plan: once #536365 lands on `master`, I will rebase and **drop both `lld` workarounds** (the whole `mono` commit and foundationdb's `NIX_CFLAGS_LINK`), since the central ld64 fix makes them unnecessary and avoids the extra rebuilds. The remaining foundationdb changes are unrelated to ld64 hardening and will stay:

- `meta.platforms`: add `aarch64-darwin`
- gate `-DUSE_LD=GOLD` to Linux (gold / `--disable-new-dtags` are ELF-only)
- OpenSSL `.so` -> `.dylib`
- `separateDebugInfo` is Linux/ELF only
- `llvm-ar` / `llvm-ranlib` for LTO archiving (Linux uses gold + gcc-ar)
- `-DFMT_CONSTEVAL=` for the vendored fmt 8.1.1 consteval failure under the non-Apple LLVM clang

So this is intentionally waiting on staging-next before final cleanup.
