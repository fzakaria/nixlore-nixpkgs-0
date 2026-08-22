From: "pablodz" <pablodz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sat, 22 Aug 2026 00:08:43 +0000
Message-ID: <555163.c5376662838@nixpkgs.nixlore.dev>
In-Reply-To: <555163@nixpkgs.nixlore.dev>
References: <555163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555163#issuecomment-5376662838
X-GitHub-Login: pablodz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555163 -P atuin-desktop -P equibop -P goofcord -P opencode-desktop -P surrealist -P balatro-mod-manager -P duplicati -P windmill -P anytype`
Commit: `07a13fbaf98f0aae985b3e4e0440f27b2e60f31a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kilo

  :white_check_mark: 28 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- beamMinimal29Packages.livebook
- livebook
- bun
- context-mode
- convertx
- cyberstrike
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- gowebly
- handy
- home-assistant-custom-lovelace-modules.navbar-card
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- swagger-typescript-api
- vimPlugins.kulala-nvim

**9 packages were explicitly skipped and NOT built** — not silently omitted: `atuin-desktop`, `equibop`, `goofcord`, `opencode-desktop`, `surrealist`, `balatro-mod-manager`, `duplicati`, `windmill`, `anytype`. The first five pull `electron-unwrapped` (42.9.3 and 43.4.1), which my machine cannot build in reasonable time; the rest are heavy Rust/.NET builds. `anytype` was skipped because its `node_modules` FOD fails with a hash mismatch on master, independently of this PR (see #549854). These still need coverage from someone with the capacity, or from `nixpkgs-review-gha`.

Only `x86_64-linux` was built. `aarch64-linux` and `aarch64-darwin` are untested; their source hashes were verified with `nix store prefetch-file` only.

### `kilo` is broken on master too, not by this PR

Same failure, same line, on both sides — only the version banner differs:
```
# this PR (bun 1.4.0)
node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
error: Kilo Console build failed with exit code 126
Bun v1.4.0 (Linux x64)

# master @ 2657043f2537984f79aa443d3d4175bfa333fb0d (bun 1.3.13)
node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
error: Kilo Console build failed with exit code 126
Bun v1.3.13 (Linux x64 baseline)
```
It looks like a missing `patchShebangs` on `kilo`'s vendored `node_modules/.bin`, unrelated to the bun version.

### The regression that held #519796 is gone

The four packages that failed the May review on #519796 (`opencode`, `filen-cli`, `gitlab-duo`, `ghui` — segfaults from `bun build --compile` under `autoPatchelfHook`, [oven-sh/bun#31023](https://github.com/oven-sh/bun/issues/31023)) now build **and run**. Upstream fixed it in [oven-sh/bun#31024](https://github.com/oven-sh/bun/pull/31024), merged 2026-07-29, shipped in 1.4.0.

All binaries below were executed from their built store paths (real exit codes, not piped):
```
bun                    bun --version                     0  1.4.0
opencode               opencode --version                0  1.18.18
filen-cli              filen --version                   0  Filen CLI v0.0.36
gitlab-duo             duo --version                     0  9.6.0
ghui                   ghui --version                    0  0.4.6
gleam                  gleam --version                   0  gleam 1.18.1
mystmd                 myst --version                    0  v1.9.1
swagger-typescript-api swagger-typescript-api --version  0  13.9.3
gitlab-ci-local        gitlab-ci-local --version         0  4.74.0
hunk                   hunk --version                    0  0.18.0
kulala-fmt             kulala-fmt --version              0  4.3.4
cyberstrike            cyberstrike --version             0  1.1.16
gowebly                gowebly --help                    0  Usage of gowebly...
jxscout                jxscout --help                    0  jxscout | static files downloader...
handy                  handy --help                      0  Handy - Speech to Text
```
`convertx` is a web server, so it was actually served rather than version-checked:
```
$ convertx
ConvertX v0.18.0
🦊 Elysia is running at http://localhost:3211

$ curl -i http://127.0.0.1:3211/
HTTP/1.1 302 Found
Location: /setup

$ curl -sL http://127.0.0.1:3211/setup
HTTP=200 bytes=1917  <title>ConvertX | Setup</title>
```
And the `bun build --compile` reproducer itself, on a binary that went through `autoPatchelfHook`:
```
$ bun build --compile ./c.js --outfile ./cbin
  [2ms]  bundle  1 modules
[128ms] compile  ./cbin
$ ./cbin && echo "exit=$?"
compiled ok 1.4.0
exit=0
```
---

*Disclosure, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): the builds and checks above were run on my machine at my direction, and this comment was drafted with Claude Code (claude-opus-5). The results are copied from real command output; the skipped-package list and the `kilo` comparison are stated so they can be checked rather than taken on trust.*
