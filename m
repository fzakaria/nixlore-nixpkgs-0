From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Sun, 18 Oct 2026 06:42:04 +0000
Message-ID: <575504.c6246673474@nixpkgs.nixlore.dev>
In-Reply-To: <575504@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504#issuecomment-6246673474
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review
```
$ nixpkgs-review rev pkg-update-easytier-2.7.0 -b nixos-unstable --systems x86_64-linux
```
Reviewed commit `0d5521ab62` against `nixos-unstable` (`02c087f3fe`), which is the base this branch is built on.

Impacted packages on `x86_64-linux`: `easytier` (2.6.4 → 2.7.0), plus `terracotta` and `hmcl` (`hmcl` consumes `terracotta` from nixpkgs, which links `easytier`).

  ⏩ 2 packages blacklisted
- `nixos-install-tools`
  - `tests.nixos-functions.nixos-test`

  ✅ 3 packages built
- `easytier`
  - `hmcl`
  - `terracotta`

Both NixOS tests pass as well (`nixosTests.easytier`, `nixosTests.easytier-modular`). The `https://` peer discovery panic reported upstream as EasyTier/EasyTier#2607 was reproduced on the previous build and is gone with the backport in the second commit.
