From: "mplibunao" <mplibunao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Sun, 17 May 2026 03:02:12 +0000
Message-ID: <518359.c4469005425@nixpkgs.nixlore.dev>
In-Reply-To: <518359@nixpkgs.nixlore.dev>
References: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359#issuecomment-4469005425
X-GitHub-Login: mplibunao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kubukoz

The root cause: **upstream doesn't ship a `package-lock.json`** — only `bun.lock` + `package.json`:

```
$ gh api repos/kitlangton/ghui/contents/ --jq '.[].name'
bun.lock
flake.lock
package.json
packages
```

So `npm install --package-lock-only` in `npmDeps.prePatch` regenerates the lockfile from scratch on every build. That introduces two sources of non-determinism:

1. **Per-platform** (the main one): npm resolves `optionalDependencies` based on host `cpu`/`os`. Native-binary packages like `@rollup/rollup-{darwin-arm64,linux-x64-gnu,...}` / `@swc/core-*` / `esbuild-*` differ across darwin-arm64 / linux-x64 / darwin-x64 / linux-aarch64. Different lockfile → different tarball set → different FOD hash.
2. **Per-time** (smaller): without an upstream lockfile to pin from, semver ranges in `package.json` resolve to whatever's latest on the npm registry at fetch time.

The risk I flagged in my pre-PR `nixpkgs-review` comment was this exact failure mode, but my local review on aarch64-darwin couldn't surface the cross-platform drift on its own. Apologies for the round-trip cost here.

Two paths I can see, both with real tradeoffs — wanted to surface them before pushing more code:

**A. Vendor `package-lock.json` in nixpkgs.** Generate once, commit alongside `package.nix`, replace the `npm install --package-lock-only` step with `cp ${./package-lock.json} package-lock.json`. Same lockfile applied everywhere → identical hash. *Downsides:* the lockfile is a large generated artifact in-tree (noisy diffs), every version bump requires regenerating it, and the committed file can drift from what `npm` would naturally produce as npm/registry evolves. Not a great long-term shape.

**B. Switch to Bun-native packaging.** `bun.lock` is the lockfile upstream actually maintains, and the build already runs on Bun. Arguably the correct long-term fit, but I couldn't find any existing `buildBunPackage` / `fetchBunDeps` helper in nixpkgs — would mean inventing the tooling, not just adopting it. Much bigger scope than this PR.

Open to other approaches I'm not seeing — you'll have better intuition for what's idiomatic here.

---

🤖 Drafted with assistance from Claude (Anthropic) — diagnosis verified locally; no code changes pushed until we agree on direction.
