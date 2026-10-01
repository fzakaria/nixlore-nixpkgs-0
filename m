From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Thu, 01 Oct 2026 12:30:58 +0000
Message-ID: <565131.c5931510878@nixpkgs.nixlore.dev>
In-Reply-To: <565131@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131#issuecomment-5931510878
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @aliheidary1381. I wonder about `There were two upstream bugs that I encountered (explained in the comments)`, I didn't find anything in comments, what were you referring to in here?

1. `rlemon` inside `libsql-sqlite3-parser` should be run during build, with glibc, not musl. When building a static target package (musl), `libsql-sqlite3-parser` correctly asks `cc-rs` to compile on the host (glibc). But `cc-rs` ignores it ([here](https://github.com/rust-lang/cc-rs/blob/eca35e15cb9005ac555cbf0dc59765142f338c46/src/lib.rs#L2764)), and appends a static flag on build, because the crate as a whole is being built for a static (musl) target.

2. When building static targets, Rust defaults to Static PIE linking. When the Rust package depends on C/C++ codes, nixpkgs' rustPlatform still uses the standard static `pkgsStatic.stdenv.cc` (no PIE), which breaks the build. I'm guessing that this is an issue for all Rust packages that depend on C/C++ on Nix? Maybe a better option was to use a custom `stdenv.cc` with `--with-pic` in Rust builds?
