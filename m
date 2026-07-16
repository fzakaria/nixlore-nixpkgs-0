From: "DhashS" <DhashS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bazelisk: add NixOS module; remove "does not work" warning
Date: Thu, 16 Jul 2026 08:25:47 +0000
Message-ID: <510826.c4989742065@nixpkgs.nixlore.dev>
In-Reply-To: <510826@nixpkgs.nixlore.dev>
References: <510826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510826#issuecomment-4989742065
X-GitHub-Login: DhashS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebased this onto current `master` — clean, no conflicts, and all required CI checks are green again. (The only non-green items are the stale ofBorg Darwin builds, which are non-required and have been stuck pending; the change is Linux-only, 2 rebuilds.)

@hythera — as the `bazelisk` package maintainer, would you be up for taking a look? Happy to make any changes.

Quick recap of what it does: adds a `programs.bazelisk` NixOS module so bazelisk-downloaded (unpatched) Bazel binaries work on NixOS — it enables `envfs` so `/bin/bash` resolves, writes `/etc/bazel.bazelrc` pointing `--action_env=PATH`/`--host_action_env=PATH` at Nix store tools, and optionally sets `CC`/`CXX` for `rules_cc` toolchain detection. It also drops the outdated "does not work on NixOS" warning from the package meta. There's a NixOS VM test (`nixos/tests/bazelisk.nix`).

Verified against a real project (Rust + TypeScript + Swift rules): 27/27 targets build on both Bazel 9.0.1 and 9.0.2 just by switching `.bazelversion`. Thanks!
