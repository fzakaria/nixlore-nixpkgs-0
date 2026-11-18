From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.3.0 -> 2.3.2
Date: Wed, 18 Nov 2026 17:42:05 +0000
Message-ID: <590009.c6986603222@nixpkgs.nixlore.dev>
In-Reply-To: <590009@nixpkgs.nixlore.dev>
References: <590009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590009#issuecomment-6986603222
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**aarch64-darwin verification of head `c797c9569ce4`** (local build on Apple silicon):

- The Darwin `node_modules` `outputHash` in this commit (`sha256-s/PGE0dN3KoZEaF6x5oSmCx8MVh+TiQ45CquxNxHR8s=`) was obtained from a fake-hash build of this derivation — note that the previously-drafted empty `""` hash fails at eval time ("empty hash requires explicit hash algorithm"), so it could never have built as-is
- `nix build .#opencode .#opencode-desktop` — ✅ both built; FOD hash matched and both derivations' `versionCheckHook` install checks passed
- `opencode --version` → `opencode v2.3.2`; embedded desktop `opencode-cli --version` → `opencode v2.3.2`; `--help` exits 0
- `share/cli.json`, `share/config.json`, `share/theme.json` parse; `theme.json` is byte-identical to upstream `v2.3.2` (`services/site/public/v1/docs/theme.json`)
- bash/zsh/fish completions installed
- `codesign --verify --deep --strict` passes on `OpenCode.app` (rcodesign ad-hoc signing, incl. nested bundles)

Caveat: my local builder runs with `sandbox = false`. @delafthi — when you have a chance, a nixpkgs-review run would give the sandboxed confirmation (review CI uses `sandbox = relaxed`).
