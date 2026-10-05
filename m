From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] git: 2.55.0 -> 2.56.0
Date: Mon, 05 Oct 2026 21:41:21 +0000
Message-ID: <567961.c6003559627@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961#issuecomment-6003559627
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've pushed my commits on top of yours:

- git: drop obsolete cross RUST_TARGET_DIR substitution
- git: use the host's iconv(1) for cross installCheck
- git: disallow the build shell that cross builds could actually leak
- git: drop dead grep substitution in git-sh-setup
- git: use gpl2Only instead of the deprecated gpl2 alias
- git: patch script shebangs with non-interactive bash
- git: only add a build compiler for cross builds with Rust

I also dropped 8becdafb1d1e (git: provide `curl-config` in nativeBuildInputs). It isn't needed: the existing `ac_cv_prog_CURL_CONFIG` configure flag already points at the right `curl-config`. Curious what needed it.

Built with and without Rust (`gitMinimal` has no Rust variant) on:

- x86_64-linux
- `pkgsCross.aarch64-multiplatform`
- `pkgsCross.riscv64`
- `pkgsStatic`
- `pkgsMusl`

For musl, I had to set `doCheck = false` on sqlite, because sqlite 3.53.3's test suite currently fails on musl on staging. That's unrelated to this PR.
