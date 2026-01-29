From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Thu, 29 Jan 2026 01:54:24 +0000
Message-ID: <448010.c3814908549@nixpkgs.nixlore.dev>
In-Reply-To: <448010@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#issuecomment-3814908549
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there are people who would like to run this right now, I'm sharing a one-liner:
```
nix develop --impure --expr 'with (import (builtins.getFlake "github:nixos/nixpkgs?ref=pull/448010/head") {}); pkgs.mkShellNoCC { packages = [ (python3.withPackages (ps: [ ps.pyghidra ])) ghidra]; shellHook="ghidra-pyghidraRun";}'
```
