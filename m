From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminusdb: link Nixpkgs jemalloc statically
Date: Sun, 22 Nov 2026 00:32:44 +0000
Message-ID: <590492.c7071621242@nixpkgs.nixlore.dev>
In-Reply-To: <590492@nixpkgs.nixlore.dev>
References: <590492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590492#issuecomment-7071621242
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a long overdue review of `CONTRIBUTING.md`and [NixOS Release Wiki – Release Process](https://nixos.github.io/release-wiki/Release-Process.html) this actually looks fine to merge straight into `master`? (Happy to retarget if there's a separate convention, though!)

- My only edit to `jemalloc/package.nix` adds me to `meta.maintainers`
- The *new* `static` option on its Rust helper defaults to `false`
- Only TerminusDB uses the new option with `static = true`, and everything else keeps its existing behaviour

So it doesn't trigger a mass rebuild, just one on Linux and one on Darwin, both `terminusdb`: [Eval Summary](https://github.com/NixOS/nixpkgs/actions/runs/44552552266?pr=590492).
