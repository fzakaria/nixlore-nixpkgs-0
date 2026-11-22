From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Sun, 22 Nov 2026 19:10:11 +0000
Message-ID: <569968.c7084162613@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7084162613
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While rebuilding the failed packages' FODs I noticed that `gitify.pnpmDeps` builds on master but fails on this PR:
```
gitify-pnpm-deps> ✓ Lockfile passes supply-chain policies (890 entries in 14.4s)
gitify-pnpm-deps> [ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with "frozen-lockfile" because pnpm-lock.yaml is not up to date with <ROOT>/package.json
gitify-pnpm-deps>
gitify-pnpm-deps> Note that in CI environments this setting is true by default. If you still need to run install in such cases, use "pnpm install --no-frozen-lockfile"
gitify-pnpm-deps>
gitify-pnpm-deps>   Failure reason:
gitify-pnpm-deps>   specifiers in the lockfile don't match specifiers in package.json:
gitify-pnpm-deps> * 1 dependencies are mismatched:
gitify-pnpm-deps>   - vitest (lockfile: catalog:, manifest: 5.0.4)
gitify-pnpm-deps>
```
Other packages whos pnpmDeps fails (excluding hash mismatches)
- `microsoft-rush`: ERR_PNPM_LOCKFILE_CONFIG_MISMATCH  Cannot proceed with the frozen installation. The current "settings.autoInstallPeers" configuration doesn't match the value found in the lockfile
- `n8n`: ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with "frozen-lockfile" because pnpm-lock.yaml is not up to date with <ROOT>/package.json
- `t3code.passthru.unwrapped`: Error: ERR_PNPM_OUTDATED_LOCKFILE
- `umami`: Error: ERR_PNPM_UNSUPPORTED_ENGINE

New package failures (where `pnpmDeps` hash was the same on master and package also builds on master)
- `apify-cli`: ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
- `deadlock-mod-manager-cef`: Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases: tauri (v2.11.5) : @tauri-apps/api (v2.12.4)
- `readest`: Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases: tauri (v2.11.5) : @tauri-apps/api (v2.10.1)
- `vue-language-server`: [ERR_PNPM_OUTDATED_LOCKFILE] Cannot install with "frozen-lockfile" because pnpm-lock.yaml is not up to date with <ROOT>/extensions/vscode/package.json

For some of these failures my guess is pnpm doesn't like that we removed some metadata to keep some hashes backwards compatible.

Hash mismatches (20)
- `aonsoku`
- `aurral`
- `bash-language-server`
- `clash-verge-rev`
- `cspell`
- `elk`
- `froide`
- `gradient-frontend`
- `grimmory`
- `heroic-unwrapped`
- `karakeep`
- `mealie`
- `misskey`
- `python314Packages.django-filingcabinet`
- `rsshub`
- `shiru`
- `splayer-next`
- `vencord`
- `vesktop`
- `vikunja`
