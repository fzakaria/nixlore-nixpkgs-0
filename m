From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-staging: add cargo (Linux only); rm unused argument
Date: Sat, 15 Nov 2025 01:37:19 +0000
Message-ID: <460211.c3535314551@nixpkgs.nixlore.dev>
In-Reply-To: <460211@nixpkgs.nixlore.dev>
References: <460211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460211#issuecomment-3535314551
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the justification would be both ease of bisecting and ease of testing when we have PRs. Being able to answer the question "does my package with Rust in the closure build on a recent staging?" without "idk you'll see when hydra builds staging-next" or building it yourself (which will either take a long time or require a particularly powerful build machine) would be nice. Especially since there are likely multiple PRs to staging at any given time that need the same rustc, and which probably aren't being tested by the same people, I would think this avoids some waste, even given the load on Hydra.

Here are some excerpts some Matrix logs from the discussions Emily mentioned in the linked PR. It seems that at least @emilazy and @philiptaron do (or at least did) want some version of this. And they could likely give a better justification than I :).
```
Tue, Aug 20, 2024, 21:07:38 - Philip Taron (UTC-8): I really like the stdenv _tests_ as the target on staging, because it builds both stdenv (cool) and nix (cool) which in turn builds Rust and Cargo and LLVM (cool)

Wed, Aug 21, 2024, 17:35:48 - Philip Taron (UTC-8): <@emilazy:matrix.org "how about we drop the minimal IS..."> Cosign this sensible trade. `nix-build -A tests.stdenv` and `nix-build lib/tests/release.nix` are what I was thinking of.
Wed, Aug 21, 2024, 17:41:39 - emily (@emilazy:matrix.org): what's your reasoning on the latter? checking that the compiler hasn't broken the built Nixes?
Wed, Aug 21, 2024, 17:41:44 - emily (@emilazy:matrix.org): or checking `lib` changes in stdenv, or?
Wed, Aug 21, 2024, 17:45:36 - Philip Taron (UTC-8): Building several Nix versions (which the lib tests do) builds a _nice_ selection of heavily used compiler tools and infrastructure.
Wed, Aug 21, 2024, 17:46:33 - Philip Taron (UTC-8): The tests themselves are super lightweight -- it's all about the closure.
Wed, Aug 21, 2024, 17:49:30 - emily (@emilazy:matrix.org): I feel like the things that make sense to consider building are "tools that help people use/test staging" – so things like stdenv and other things that are far up the dependency tree – and "things that are likely to flag up particularly critical staging issues ahead of -next"
Wed, Aug 21, 2024, 17:49:35 - emily (@emilazy:matrix.org): I worry that a handful of Nixes aren't pulling their weight there
Wed, Aug 21, 2024, 17:51:08 - Philip Taron (UTC-8): No, they certainly don't as such. It's Perl, some Python (for Sphinx, I think), LLVM, cargo/rust that I care about, but I also want to see them be used to build something, and that something be shown to work. So this is that "vertical slice", thin or thick.
Wed, Aug 21, 2024, 17:51:44 - Philip Taron (UTC-8): The `nixpkgs-manual` might do as well.
Wed, Aug 21, 2024, 17:52:48 - emily (@emilazy:matrix.org): I think `tests.stdenv` seems like a good starting point and we could expand it later if we feel ambitious. I'm just thinking that especially if we're doing this continually rather than on a schedule, it's a lot of cycles spent on Nix when we're already worrying about cache size inflation etc.
Wed, Aug 21, 2024, 17:53:36 - emily (@emilazy:matrix.org): Rust and LLVM do seem nice though. the nice thing about stdenv is that it's the obvious Schelling point for the *one* package to test the build of and cache for, because after all you literally cannot not build it

Fri, Aug 30, 2024, 11:53:37 - emily: we really do need a Hydra staging jobset that builds up to at least Rust 🫠
Fri, Aug 30, 2024, 12:02:50 - emily: it would be nice if we could find something natural that includes LLVM/Rust but not, like, 5 versions of Nix
```
