From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix rust cross-compilation
Date: Thu, 26 Feb 2026 18:33:59 +0000
Message-ID: <494424.r3862870509@nixpkgs.nixlore.dev>
In-Reply-To: <494424@nixpkgs.nixlore.dev>
References: <494424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494424#pullrequestreview-3862870509
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> It feels like there is surely a better way to do this?

there are two angles here:
1. 99% of projects wrapping rust inside another build system by invoking `cargo build`, but not `cargo install` are doing it wrong. they've _assumed_ cargo will place its output in a specific directory, but not actually _instructed_ cargo to do so; they should rather invoke `cargo build` with `--out-dir $RUST_TARGET_DIR/${profile:-debug}`, or invoke `cargo install` instead of manually doing the install & let it derive the same out-dir at install time as it does build time.
2. cargo should expose the output in a way that's uniform across native v.s. cross builds. at one point there was a GitHub issue for rust-project/cargo about always placing the output into `target/$triple/$profile` and symlinking `target/$profile -> target/$triple/$profile` for back compat (or something along those lines). IIRC they backtracked after implementing a proof-of-concept for reasons that are beyond me.

a 3rd angle is to say "nixpkgs has about 20 packages where we patch upstream's build files (meson, Makefile, etc) in exactly the same way. lets consolidate that into a common place and implement it universally." e.g. have our `cargo` pass `--target "${rustHostPlatformSpec}" --out-dir "target/$profile"` on to the unwrapped cargo, if the caller hasn't specified these flags.

i think the case for no. 3 is pretty strong by now. would be happy to point the way & provide reviews for anyone interested in putting that patch together.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
