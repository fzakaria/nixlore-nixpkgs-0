From: "califlower" <califlower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencode
Date: Mon, 09 Nov 2026 17:39:58 +0000
Message-ID: <585600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585600
X-GitHub-Login: califlower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (26.11)

### Steps to reproduce

1. On aarch64-darwin, run `nix build nixpkgs#opencode` at a revision with opencode 2.2.5 or later.
2. Neither `opencode-2.2.5` nor `opencode-node_modules-2.2.5` is in `cache.nixos.org` (404).
3. Nix builds `opencode-node_modules-2.2.5` locally. That runs `bun install`, which needs network access to npm.

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/352872510

Edit: this originally linked 352438346, which is the `opencode-desktop` job. 352872510 is the `opencode` CLI job (2.2.6).

### Additional context

Hydra has failed to build 2.2.5 on aarch64-darwin four times (352438304, 352049199, 351931931, 351862332). Three of them failed with "Output limit exceeded" on `opencode-node_modules-2.2.5`, and the fourth is a dependency failure. The last cached darwin build is 2.2.1.

I think the node_modules output is over Hydra's size limit, but I haven't measured it. It may be the native binaries for every platform that `--cpu="*"` pulls in.

Without a cached build, users must run `bun install` themselves, which fails whenever `registry.npmjs.org` isn't reachable.

### Notify maintainers

@delafthi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585600
