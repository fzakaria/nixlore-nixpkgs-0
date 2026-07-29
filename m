From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.17.0 -> 1.18.0
Date: Wed, 29 Jul 2026 16:17:30 +0000
Message-ID: <547128.c5120529943@nixpkgs.nixlore.dev>
In-Reply-To: <547128@nixpkgs.nixlore.dev>
References: <547128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547128#issuecomment-5120529943
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that's another time this nix derivation need to exclude a tests from the test suites because it's introduce a new issues (this time gleam test want to be sure some files are supposed to be ignored from git).
But last time a PR for 1.17 did land where there was some broken test that mean nobody was able to build the package. For that another extra commit was needed and on the gleam discord (and elsewhere) it was really confusing for a lot of people.

So what I would like to ask right now before anybody merged this PR is why bother with running gleam rust test inside nixpkgs sandbox ? Those tests are definitely not as easy as some basic rust program, depend on tiny fragile thing and last but not least are futile since gleam team do assure before releasing a new version their tagged version do pass all of their quality tests. I think we are just wasting time and CPU to fight some nix flaky test for zero gain. And even just make some mistake.

So what do you think, do you think removing every tests from the derivation and just build and ship the result would be a better thing for today and future version.

Also as a remark I would like to say that even [homebrew](https://github.com/Homebrew/homebrew-core/pull/295915) don't care about running gleam cargo test and just try to see the gleam cli can create a new project and run.
