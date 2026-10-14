From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] git: compress closure
Date: Wed, 14 Oct 2026 08:01:35 +0000
Message-ID: <572595.c6163757631@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595#issuecomment-6163757631
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I've correctly understood things from the skim I've given so far, this PR replaces the current gitMinimal package, which in particular has a restricted set of input packages required to build it, with one of the outputs of the git package.

Yes, that's the idea. By making gitMinimal a subset of the same package, we don't have to worry about the duplication anymore.

Did some more eval checks. The only real issue was cygwin cross, which is currently broken (but I pushed a fix for that).

| Category | Attribute | Platform / config | Last known result |
|---|---|---|---|
| Native | `git` | x86_64-linux | drvPath changed (expected) |
| Native | `gitMinimal` | x86_64-linux | drvPath changed (expected) |
| Native | `gitBootstrap` | x86_64-linux | new on branch (expected — PR's new pkg) |
| Native | `gitSetupHook` | x86_64-linux | drvPath changed (expected) |
| Native | `goConsumer` (`gh`, exercises `go/module.nix`'s `gitMinimal` input) | x86_64-linux | drvPath changed (expected) |
| Native | `git` | aarch64-linux | drvPath changed (expected) |
| Native | `gitMinimal` | aarch64-linux | drvPath changed (expected) |
| Native | `gitBootstrap` | aarch64-linux | new on branch (expected) |
| Native | `gitSetupHook` | aarch64-linux | drvPath changed (expected) |
| Native | `goConsumer` (`gh`) | aarch64-linux | drvPath changed (expected) |
| Native | `git` | aarch64-darwin | drvPath changed (expected) |
| Native | `gitMinimal` | aarch64-darwin | drvPath changed (expected) |
| Native | `gitBootstrap` | aarch64-darwin | new on branch (expected) |
| Native | `gitSetupHook` | aarch64-darwin | drvPath changed (expected) |
| Native | `goConsumer` (`gh`) | aarch64-darwin | drvPath changed (expected) |
| Static/musl | `gitMinimal` | `pkgsStatic` (under x86_64-linux) | drvPath changed (expected) |
| Static/musl | `gitMinimal` | `pkgsMusl` (under x86_64-linux) | drvPath changed (expected) |
| Cross | `gitMinimal` | `pkgsCross.aarch64-multiplatform` | drvPath changed (expected) |
| Cross | `freshBootstrapTools` (Hydra/ofBorg's own bootstrap-regression check, see `all-packages.nix`) | `pkgsCross.aarch64-multiplatform` | identical drvPath, zero change — doesn't use `gitMinimal` |
| Cross | `gitMinimal` | `pkgsCross.mingwW64` | fails identically on both revisions — pre-existing, unrelated (`openssl/3.5/fix-mingw-linking.patch` missing from the tree) |
| Cross | `gitMinimal` | `pkgsCross.riscv64` | drvPath changed (expected) |
| Cross | `freshBootstrapTools` | `pkgsCross.x86_64-freebsd` | identical drvPath, zero change — doesn't use `gitMinimal` |
| Cross (ad hoc) | `gitMinimal` | `pkgsCross.x86_64-cygwin` | was the confirmed regression (`python3` not supported on `x86_64-cygwin`) — fixed by `cd912a5e`, now instantiates |
| Bootstrap | `cygwinBootstrap` (`pkgs/stdenv/cygwin/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; }`, the real `release-cross.nix` entry point) | Cygwin cross bootstrap tools | fails on both revisions with the same pre-existing, unrelated `stack overflow; max-call-depth exceeded` (confirmed identical after the fix too) |
