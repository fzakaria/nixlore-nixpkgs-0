From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.17.0 -> 1.18.0
Date: Wed, 29 Jul 2026 16:22:42 +0000
Message-ID: <547128.c5120587155@nixpkgs.nixlore.dev>
In-Reply-To: <547128@nixpkgs.nixlore.dev>
References: <547128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547128#issuecomment-5120587155
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So what I would like to ask right now before anybody merged this PR is why bother with running gleam rust test inside nixpkgs sandbox ? Those tests are definitely not as easy as some basic rust program, depend on tiny fragile thing and last but not least are futile since gleam team do assure before releasing a new version their tagged version do pass all of their quality tests. I think we are just wasting time and CPU to fight some nix flaky test for zero gain. And even just make some mistake.

I think removing the tests entirely is the wrong approach. It's only a very small number of tests which can't be run inside the nix sandbox, and if we don't run any tests it seems more likely that packing issues might slip through to master. There are still many valuable tests that get run currently by `cargo test` including compiling some gleam projects.
