From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc: built without Lua support on aarch64-darwin since apple-sdk_26 26.5
Date: Sat, 11 Jul 2026 23:22:16 +0000
Message-ID: <540900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540900
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug


On current `nixos-unstable` (aarch64-darwin), the top-level `pandoc` package — `justStaticExecutables haskellPackages.pandoc-cli`, i.e. the statically linked build — is compiled without Lua support (`Features: +server -lua`, `Scripting engine: none`). The dynamic `haskellPackages.pandoc-cli` from the same tree still has it (`+server +lua`, `Lua 5.4`).

The build itself succeeds and is cached, so the regression is silent: any later consumer that runs `pandoc --lua-filter …` fails at use time with

```
This version of pandoc has been compiled without Lua support.
```

I hit this via nixvim manpage generation during a `nix-darwin` system build. It seems like the culprit is the implicit compiler flag changes between Apple SDK 26.4 to 26.5.

- `pandoc` version: `3.7.0.2`
- nixpkgs rev: `0bb7ec54c8483066ec9d7720e780a5caa71f8612` (also current `nixos-unstable` HEAD)
- Platform: `aarch64-darwin`

### Steps to reproduce

1. Static (top-level `pandoc`) — **missing** Lua:

   ```console
   $ nix run github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612#pandoc -- \
       --version | grep -iE 'Features|Scripting'
   Features: +server -lua
   Scripting engine: none
   ```

2. Dynamic (`haskellPackages.pandoc-cli`), same rev — **has** Lua:

   ```console
   $ nix run github:NixOS/nixpkgs/0bb7ec54c8483066ec9d7720e780a5caa71f8612#haskellPackages.pandoc-cli -- \
       --version | grep -iE 'Features|Scripting'
   Features: +server +lua
   Scripting engine: Lua 5.4
   ```

Same rev, same `pandoc 3.7.0.2` — only the static wrapper differs. Just for fun, I rebuilt on `nixos-unstable` but with the apple SDK manually toggled back to 26.4 (which I don't recommend btw, it took a _long_ time), and it showed `+server +lua`. I've attached the build logs here:

[pandoc-lua-sdk26.5-build-logs.tar.gz](https://github.com/user-attachments/files/29932082/pandoc-lua-sdk26.5-build-logs.tar.gz)

### Expected behaviour

The static top-level `pandoc` should report `Features: +server +lua` / `Scripting engine: Lua 5.4`, matching the dynamic `pandoc-cli` and matching pandoc's behaviour before the SDK 26.5 bump. Losing the Lua scripting engine should, at minimum, be a hard build failure rather than a silently-degraded binary that ships to the cache.

### Screenshots

_No response_

### Relevant log output

```console
# static pandoc @ 0bb7ec54 (SDK 26.5)
Features: +server -lua
Scripting engine: none

# dynamic haskellPackages.pandoc-cli @ 0bb7ec54 (same tree)
Features: +server +lua
Scripting engine: Lua 5.4

# same tree, apple-sdk_26 reverted 26.5 -> 26.4, static pandoc rebuilt:
Features: +server +lua
Scripting engine: Lua 5.4
```

### Additional context

I took the exact `0bb7ec54` tree and patched *only* `pkgs/by-name/ap/apple-sdk/metadata/versions.json`, reverting the `"26"` entry
26.5 → 26.4 (nothing else changed), then rebuilt the static `pandoc`:

| tree | `apple-sdk_26` | static `pandoc` `--version` | Lua |
|---|---|---|---|
| `0bb7ec54` as-is | 26.5 | `+server -lua` / `none` | absent |
| `0bb7ec54` + one-line SDK revert | 26.4 | `+server +lua` / `Lua 5.4` | present |

Same rev, same `pandoc 3.7.0.2`, same `justStaticExecutables` build — the SDK version is the only variable, and it flips Lua on/off. The responsible commit is `a81408d15c1368116b81656f2074d4f405e333e1` (*apple-sdk_26: 26.4 -> 26.5*).
 It looks like pandoc's closure pulls `libcxx-21.1.6+apple-sdk-26.5` (SDK 26.5 reaches `pandoc` through `libcxx` even though the default `apple-sdk` is 14.4). `pandoc-cli`'s `lua` flag is an automatic Cabal flag (`default: True`, no `manual:` line ⇒ `manual: False`), and nixpkgs does not pin it on (the `pandoc-cli` `configure` line carries no `-flua`), so Cabal is free to silently switch it off — producing a successful, Lua-less binary instead of failing. Under SDK 26.5 that is exactly what happens; under 26.4 it is not, and the `server` flag (also default-on) is unaffected either way.

*Disclosure: this report was drafted with assistance from Claude (Opus 4.8). I have reviewed it and independently verified the reproduction and the single-variable SDK-revert result on my own machine.*

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NixOS/darwin-core @NixOS/haskell
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540900
