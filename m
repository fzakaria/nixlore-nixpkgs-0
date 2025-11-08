From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 07:56:38 +0000
Message-ID: <459626.c3506123860@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506123860
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on Darwin because of [broken `cpptrace` tests](https://hydra.nixos.org/eval/1819956?filter=cpptrace&compare=1819941&full=), likely because the [current version of `libdwarf`](https://github.com/NixOS/nixpkgs/blob/ae814fd3904b621d8ab97418f1d0f2eb0d3716f4/pkgs/by-name/li/libdwarf/package.nix#L14) is [too new for `cpptrace`](https://github.com/jeremy-rifkin/cpptrace/blob/787d8af6f66c12b16d7db5f479467100fc2282cb/cmake/OptionVariables.cmake#L185). Tried to build the internal `cpptrace` on Darwin, but `libdwarf` headers are missing. This shouldn't be a blocker, though, since this will be fixed when cpptrace is bumped.

We could also temporarily disable `cpptrace` tests on Darwin, but we'll need someone with a machine to properly test `Odamex`.
