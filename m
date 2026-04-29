From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 29 Apr 2026 09:50:40 +0000
Message-ID: <511900.c4342596321@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4342596321
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there may be another separate factor at play now that V8 is able to build without hitting a timeout ([recent Hydra evals](https://hydra.nixos.org/eval/1824861) for `nixpkgs:unstable` have the `big-parallel` fix).

From what I can see, the tests (I can't tell which) are failing. Hydra jobs:
- [x86_64-linux](https://hydra.nixos.org/build/327773664) ([logs](https://hydra.nixos.org/build/327773664/nixlog/1)) - `SIGSEGV` in the tests for Deno itself
- [aarch64-linux](https://hydra.nixos.org/build/327773666) ([logs](https://hydra.nixos.org/build/327773666/nixlog/1)) - `SIGTRAP` in the tests for Deno itself
- [x86_64-darwin](https://hydra.nixos.org/build/327773669) ([logs](https://hydra.nixos.org/build/327773669/nixlog/3)) - `SIGSEGV` in the tests for Deno itself
- [aarch64-darwin](https://hydra.nixos.org/build/327773667) ([logs](https://hydra.nixos.org/build/327773667/nixlog/1)) - `SIGABRT` in tests for rusty-v8

~~I wonder if [our patches to rusty-v8](https://github.com/NixOS/nixpkgs/blob/34825baaf92e8fb2647c5e522ca47c74e344648e/pkgs/by-name/de/deno/librusty_v8.nix#L85-L98) could be involved here? They seem to me to touch sanitizers and memory-related stuff, though I'm not particularly familiar with that sort of thing.~~
EDIT: they're needed to remove some flags which our packaged clang doesn't understand (introduced in Clang 23). The nixpkgs build of chromium also does this.

FWIW I am able to successfully build Deno on my machine (`x86_64-linux`) as of current `nixos-unstable` (https://github.com/NixOS/nixpkgs/commit/1c3fe55ad329cbcb28471bb30f05c9827f724c76), but (as linked above) Hydra failed to do so.
