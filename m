From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lix: fix build on darwin
Date: Wed, 30 Sep 2026 08:18:37 +0000
Message-ID: <568529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568529
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A [previous PR](https://github.com/NixOS/nixpkgs/pull/567812) for libucontext here broke Lix for everybody on Apple, by setting `NIX_LDFLAGS = "-z,noexecstack"` on every platform (but Apple's ld64 doesn't have a `-z` option. Hence, Lix then fails to build on aarch64-darwin.

This fixes the issue, by setting the flag for ELF platforms only. Verified with `nix-build -A lix` succeeding on aarch64-darwin after, including `installCheckPhase`.

cc @RaitoBezarius

Disclosure: I used AI to help with the investigation of this fix, and for the fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568529
base-commit: 065c9d699bae0161c900e487248e770664629d6b
