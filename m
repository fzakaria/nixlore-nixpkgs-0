From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make native stdenv bootstrap more generic
Date: Thu, 07 Aug 2025 22:18:16 +0000
Message-ID: <431859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory we allow as much flexibility in `crossSystem` as in `localSystem`. In practice, practically not much more customization of `localSystem` for native compilation (i.e. with `crossSystem = null`) is possible than the default behavior of giving the appropriate `config`.

In particular I am thinking of the following use cases:

- `useLLVM = true` for native compilation.
- Changing the linker for native compilation compared to the default, e.g. `linker = "mold"` or `linker = "lld"`.
- `isStatic = true` for native compilation.

In principle, this should all work. After all, we can build these combinations of tools already for (native) cross compilation. It stands to reason that if we would just do the “default” bootstrap and then replace the tools with what we need.

An alternative would be to make the bootstrap more generic and steer into a “different direction” earlier. Currently, the bootstrap chains of the various platforms (understandably) make assumptions about the involved packages, e.g. `localSystem = { config = "x86_64-pc-linux-gnu"; linker = "lld"; }` will fail because stdenv expects to be using GNU binutils in the bootstrap stages. This seems like a hard undertaking, maybe even impossible in practice. If it works, it seems like it would be hard to maintain and test.

We could also just make more bootstrap tarballs, e.g. for Linux + useLLVM etc., but this doesn't seem very sustainable.

Reference https://github.com/NixOS/nixpkgs/issues/114510
Reference https://github.com/NixOS/nixpkgs/issues/61575
Reference https://github.com/nixOS/nixpkgs/issues/420790

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431859
