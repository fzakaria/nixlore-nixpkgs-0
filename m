From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped
Date: Thu, 20 Nov 2025 16:30:39 +0000
Message-ID: <462979.c3558977110@nixpkgs.nixlore.dev>
In-Reply-To: <462979@nixpkgs.nixlore.dev>
References: <462979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462979#issuecomment-3558977110
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clear up the confusion: there was an experimental feature in rust called `let_chains` which were available in nightly (in nixpkgs using `env.RUSTC_BOOTSTRAP = 1`). A few weeks ago it was stabilized  and got released which means it's NOT available in nightly like before and the the opting-in to the features is redundant (`#![feature(let_chains)]` can be removed). However it's only available if the project uses at least the 2024 rust edition. See more at: https://github.com/rust-lang/rust/pull/132833.

> Since the Modrinth breakage is already extant on nixos-unstable, can we merge this?

Unfortunately it needs extra changes, because that still fails on https://github.com/NixOS/nixpkgs/pull/457482.

> (More precisely, I think it's in the blast radius of the same Rust change that causes this issue, but I haven't bisected on it so I can't be sure. If someone's feeling motivated, the working commit I have pre-update is 7241bcbb4f099a66aafca120d37c65e8dda32717)

Caused by https://github.com/NixOS/nixpkgs/pull/451179
