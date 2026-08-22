From: "jagu-sayan" <jagu-sayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scryer: init at 0.17.2
Date: Sat, 22 Aug 2026 12:40:09 +0000
Message-ID: <546327.c5380467990@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327#issuecomment-5380467990
X-GitHub-Login: jagu-sayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000 :smile:  The CI runner doesn't have enough memory for this one.

The root cause: `checkPhase` builds tests using the same profile as `buildPhase`, which defaults to `release`. Upstream's [`release` profile](https://github.com/scryer-media/scryer/blob/main/Cargo.toml#L79) uses fat LTO with a single codegen unit, which forces a single-threaded final link holding the bitcode of all ~840 crates in memory at once — that can use 30GB+ of RAM.

I fixed it by setting `checkType = "debug"`, so tests build on Cargo's plain `dev` profile instead (see the [nixpkgs manual on running package tests](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#running-package-tests)). This also matches how upstream's own CI runs its test suite (`cargo nextest run` with no `--profile` flag), so it's not just a workaround.

Pushed a commit with that fix, plus a few tests disabled that fail specifically under the Nix sandbox (hardcoded `/usr/bin/env`, chmod/setgid behavior, an expired embedded trust root). I will open issues on upstream repository.
