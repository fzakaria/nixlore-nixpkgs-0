From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.2.6 -> 2.3.0
Date: Sat, 14 Nov 2026 17:50:55 +0000
Message-ID: <587786.c6881737670@nixpkgs.nixlore.dev>
In-Reply-To: <587786@nixpkgs.nixlore.dev>
References: <587786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587786#issuecomment-6881737670
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**aarch64-darwin verification of PR head `0208cdf`** (local build, since the last review run predated the updated Darwin hash):

- `nix build .#opencode .#opencode-desktop` — ✅ both built; the Darwin `node_modules` fixed-output hash `sha256-LVqM4EJpSYmAFOJpyXwj0YySJx/ip2aXR8SrufVOHtE=` matched, and both derivations' `versionCheckHook` install checks passed
- `opencode --version` → `opencode v2.3.0`; embedded desktop `opencode-cli --version` → `opencode v2.3.0`; `--help` exits 0
- `share/cli.json`, `share/config.json`, `share/theme.json` parse; `theme.json` is byte-identical to upstream `v2.3.0` (`services/site/public/v1/docs/theme.json` — old `web/public/theme.json` no longer exists at that tag)
- bash/zsh/fish completions installed
- `codesign --verify --deep --strict` passes on `OpenCode.app` (rcodesign ad-hoc signing, incl. all 12 nested bundles)

Caveat: my local builder runs with `sandbox = false`. @delafthi — could you retrigger `nixpkgs-review` on the current head so we get a sandboxed Darwin confirmation? The previous ❌ aarch64-darwin failure was against the stale hash on `dee9b2f1`.
