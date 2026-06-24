From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: run tests in debug profile
Date: Wed, 24 Jun 2026 14:05:27 +0000
Message-ID: <528878.c4790117268@nixpkgs.nixlore.dev>
In-Reply-To: <528878@nixpkgs.nixlore.dev>
References: <528878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528878#issuecomment-4790117268
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand what is happening:

- On my machine, building the nixpkgs tuwunel build takes 8m without tests and 44m with tests. The hydra machines are likely slower and busier than my workstation, so they could easily take 3x longer.
- The thing that was confusing me was that the timeout was happening while compiling the tests rather than when running them. I was looking at processes while the build was happening and it was indeed spending a huge amount of time running rustc.
- Tuwunel has 16 integration tests.  The way `cargo test` works is that it compiles every one of the integration tests into a separate binary and each of these statically links the full 110 MB worth of tuwunel.
- By default, nixpkgs builds the tests in release mode in an attempt to not recompile the library. Linking 16 tuwunels in release mode takes a really long time.
- If I configure the tests to build in debug mode, the full nixpkgs build+test takes 12m.

So, new plan is to just set `checkType = "debug"` for all platforms and run tests for all platforms.  I'll make the changes in this PR.
