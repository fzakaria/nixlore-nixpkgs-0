From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 23 Aug 2026 18:05:36 +0000
Message-ID: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split `t3code` into `t3code-cli` (server and web UI) and `t3code-desktop` (Electron app). Keep `t3code` as a warning alias for the desktop package.

The CLI derivation runs `pnpm exec vp run --filter t3 build`; upstream's task graph includes the web UI as a dependency. Only the desktop variant runs `build:desktop`, installs desktop artifacts, and references the Nix Electron package. The shared pnpm dependency fetch remains unchanged and still includes desktop npm dependencies; this is not a promise to eliminate every desktop-related tarball from the fetch.

Rebased onto `master` at `e211f4b80b83`, retaining its T3 Code 0.1.0 source, dependency hashes, and packaging updates. Provider wrappers, resource monitor, shell completions, and desktop integration remain available.

Validation for this revision:

- Formatting and `git diff --check` pass.
- Complete CLI derivation graphs on x86_64-linux and aarch64-linux contain no Electron derivations; the desktop graph does include Electron.
- Both variants evaluate with the intended build commands and share the original pnpm dependency output.
- Fresh x86_64-linux `nix-build -A t3code-cli.unwrapped --no-out-link` passed. Output: `/nix/store/4w2fnzwxw1j10hvwlsw4xbxhsf8r1i0j-t3code-unwrapped-0.1.0`.
- Actual task log contains only `apps/web` and `apps/server` builds. The server bundled the web app into `dist/client`.
- `t3 --version` reports `t3 v0.1.0`. An isolated `t3 serve --mode web` with a temporary home/state directory returned HTTP 200 and HTML on loopback; it was stopped afterward.
- The built output has no desktop executable or installed desktop app directory, and its runtime closure has no Electron package.
- No fresh ARM build or desktop runtime test is claimed for this revision; ARM was checked through derivation evaluation and dependency inspection.

Assisted by Codex (OpenAI GPT-6.1-sol); validation uses Nix derivation inspection, nixfmt, and an isolated CLI/HTTP smoke test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555814
base-commit: 2c9ba70251a5747c634cf3d4a876b32ad2ea59a4
