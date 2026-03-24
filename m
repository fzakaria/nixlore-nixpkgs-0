From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 01:18:33 +0000
Message-ID: <497946.c4114746178@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4114746178
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xhalo32 On the static library targets: shipping .c.o roughly doubles the native code footprint, and with the LLVM backend in progress upstream ([leanprover/lean4#1961](https://github.com/leanprover/lean4/issues/1961)) — as @jthulhu brought to my attention during our [Matrix](https://matrix.to/#/#dev:nixos.org) chat — Lake already dispatches between C and LLVM object compilation internally, so hardcoding the C path would be premature. The `sed` parsing of `lakefile.toml` also does not cover `lakefile.lean`. On the devShell: [addressed here](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4060576016) — I'm planning a community overlay for dev shell and tooling support once this reaches nixos-unstable.
