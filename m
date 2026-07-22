From: "koxu1996" <koxu1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: support aarch64-darwin
Date: Wed, 22 Jul 2026 05:13:40 +0000
Message-ID: <541795.c5042108856@nixpkgs.nixlore.dev>
In-Reply-To: <541795@nixpkgs.nixlore.dev>
References: <541795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541795#issuecomment-5042108856
X-GitHub-Login: koxu1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: #536365 has landed on `master` (via staging-next #541843), so the ld64 hardening SIGTRAP is gone on aarch64-darwin.

As planned, I have rebased onto master and removed both temporary `lld` workarounds:

- dropped the `mono` commit entirely - unpatched `mono` now builds on aarch64-darwin (Hydra even has it cached), so no mono change is needed here
- dropped foundationdb's `env.NIX_CFLAGS_LINK = "-fuse-ld=lld"` - FDB now links with the default (hardening-disabled) ld64; verified `libfdb_c.dylib` and all executables link cleanly with no SIGTRAP

This is now a single foundationdb-only commit. Re-verified with a sandboxed `nix build` on current master: all four outputs build, `fdbserver` / `fdbcli` run, and the x86_64-linux `.drv` is byte-for-byte identical to master.
