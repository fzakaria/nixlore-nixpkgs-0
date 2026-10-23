From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.polygon3: fix updates and tests
Date: Fri, 23 Oct 2026 14:59:16 +0000
Message-ID: <577909.c6367862497@nixpkgs.nixlore.dev>
In-Reply-To: <577909@nixpkgs.nixlore.dev>
References: <577909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577909#issuecomment-6367862497
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay added to trigger checks in Python package sets that wouldn't normally be considered: I wanted to make sure enabling the tests wouldn't break things for any supported Python version, not just the 3.13 and 3.14 versions that we normally recurse into.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 02c087f3fe673c9e317f206a627cb6b910336dbe → 27e92e251dc332dfc3545bb573e0e3dd35f33990

Expand this for a reproducible command.
```sh
npb --base 02c087f3fe673c9e317f206a627cb6b910336dbe --head 27e92e251dc332dfc3545bb573e0e3dd35f33990 --overlay 'final: prev: let inherit (final) lib; in { python311Packages = lib.recurseIntoAttrs prev.python311Packages; python312Packages = lib.recurseIntoAttrs prev.python312Packages; python315Packages = lib.recurseIntoAttrs prev.python315Packages; pypy310Packages = lib.recurseIntoAttrs prev.pypy310Packages; pypy311Packages = lib.recurseIntoAttrs prev.pypy311Packages; python313FreeThreadingPackages = lib.recurseIntoAttrs prev.python313FreeThreading.pkgs; python314FreeThreadingPackages = lib.recurseIntoAttrs prev.python314FreeThreading.pkgs; python315FreeThreadingPackages = lib.recurseIntoAttrs prev.python315FreeThreading.pkgs; }' -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `pypy310Packages.polygon3`

✅ → ✅ · 9 packages
- `pypy311Packages.polygon3`
- `python311Packages.polygon3`
- `python312Packages.polygon3`
- `python313FreeThreadingPackages.polygon3`
- `python313Packages.polygon3`
- `python314FreeThreadingPackages.polygon3`
- `python314Packages.polygon3`
- `python315FreeThreadingPackages.polygon3`
- `python315Packages.polygon3`

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `pypy310Packages.polygon3`

✅ → ✅ · 9 packages
- `pypy311Packages.polygon3`
- `python311Packages.polygon3`
- `python312Packages.polygon3`
- `python313FreeThreadingPackages.polygon3`
- `python313Packages.polygon3`
- `python314FreeThreadingPackages.polygon3`
- `python314Packages.polygon3`
- `python315FreeThreadingPackages.polygon3`
- `python315Packages.polygon3`
g
