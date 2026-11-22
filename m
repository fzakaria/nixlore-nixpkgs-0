From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.58.0 -> 1.74.0
Date: Sun, 22 Nov 2026 20:56:29 +0000
Message-ID: <590211.r6014493086@nixpkgs.nixlore.dev>
In-Reply-To: <590211@nixpkgs.nixlore.dev>
References: <590211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590211#pullrequestreview-6014493086
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Complete fix for this PR branch** · [Tested commit](https://github.com/IanHollow/nixpkgs/commit/28c4f2e4ae21b2a2084fceec9c1fbd551d231f2e)

- **Mole 1.74.0** — upstream cleanup fixes, including protection for SSH-agent and tmux socket directories.
- **Sandbox tests** — use packaged BSD `du` to restore six tests. Keep the XML plist subtest and skip the binary subtest because it needs macOS `plutil`.
- **Updater cleanup** — remove duplicate guards because Mole already detects Nix installs and blocks self-update and self-removal.

```sh
git fetch https://github.com/IanHollow/nixpkgs.git 28c4f2e4ae21b2a2084fceec9c1fbd551d231f2e && git cherry-pick FETCH_HEAD
```

**Verified:** `aarch64-darwin`, `sandbox = true`, `sandbox-fallback = false`. Build, Go tests, and installed CLI smoke checks passed.

`Assisted-by: OpenAI Codex (gpt-6.2-sol)`
