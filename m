From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: fix build with LLVM 21
Date: Sat, 14 Nov 2026 01:09:06 +0000
Message-ID: <553347.r5900296539@nixpkgs.nixlore.dev>
In-Reply-To: <553347@nixpkgs.nixlore.dev>
References: <553347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553347#pullrequestreview-5900296539
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc.llvm.version` on `master` is now `23.1.3` (`rustc` `1.99.1`), so `lib.versionOlder rustc.llvm.version "22"` evaluates to `false` and `patches` is `[]`.

I verified on `x86_64-linux` (`master` `8e530ebcbed9`, with `zstd` added to `buildInputs` in #587920 for the separate `zstd-sys` pkg-config probe failure) that `qdrant` `1.18.2` builds cleanly without the AVX-512 VNNI workaround and passes all 138 unit tests plus `versionCheckHook`, so this PR can be closed.
