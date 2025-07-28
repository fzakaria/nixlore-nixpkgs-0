From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-valgrind
Date: Mon, 28 Jul 2025 07:35:36 +0000
Message-ID: <428375.c3125921626@nixpkgs.nixlore.dev>
In-Reply-To: <428375@nixpkgs.nixlore.dev>
References: <428375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428375#issuecomment-3125921626
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this a little bit, and here is what I found:
- As described [here](https://github.com/jfrimmel/cargo-valgrind/blob/master/suppressions/README.md) the suppressions in `cargo-valgrind` are for known small leaks in the rust std library, so skipping the test as proposed in #428634 will only partially fix the issue. It _will_ fix the build, but using the nixpkgs version of `cargo-valgrind` will then continue to report the detected leak, which is making the test fail in the first place.
- The weird thing is that the detected leak is unique to the `rustc` version in nixpkgs. I can reproduce the issue (in the `cargo-valgrind` repo) by running `nix shell github:NixOS/nixpkgs/master#cargo github:NixOS/nixpkgs/master#valgrind github:NixOS/nixpkgs/master#gcc -c cargo test`, but _not_ by running `nix shell github:NixOS/nixpkgs/master#rustup github:NixOS/nixpkgs/master#valgrind github:NixOS/nixpkgs/master#gcc -c cargo +1.88 test`. The only difference between the nixpkgs `rustc 1.88` and rustup `1.88` I've found so far is that in nixpkgs the LLVM version is 20.1.6, while it is 20.1.5 for rustup. (I'm trying to see if I can downgrade LLVM in nixpkgs, just to check whether that is really the origin of the issue, but I don't think this small issue actually warrants doing that.)

I think instead of #428634, I will open a PR where I add a new suppression file, which would fix the issue more properly.
