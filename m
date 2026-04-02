From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Thu, 02 Apr 2026 03:14:28 +0000
Message-ID: <497465.c4174347650@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4174347650
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigated the unstable `t3code-node_modules` fixed-output derivation.

What I found:
- the current explicit `bun install` invocation produces the full working vendored tree on `x86_64-linux`
- on the other tested platform paths, Bun falls back to the same almost-empty `node_modules/.bun` tree that previously yielded `sha256-z5n7tD2lrr/mfpuPO4wAWUm4eKfP6GOdxN/rRZZzy1Q=` and then breaks the later `node-pty` lookup/build
- Bun's `--os` / `--cpu` overrides do not produce a usable multi-platform vendored tree here, so there isn't a safe cross-platform fixed-output hash to switch to right now

Fix pushed in `d8d3129c9638`:
- restore the working vendored hash/path for the current package
- scope `meta.platforms` to `x86_64-linux`, which is the platform where the Bun vendoring step is currently reproducible and the package build passes

Validation:
- `nix build -L .#t3code`
