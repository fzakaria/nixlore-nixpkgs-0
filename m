From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 08:40:52 +0000
Message-ID: <511735.c5301421833@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5301421833
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good — thanks for taking it. I'll close #552895 as superseded once your combined branch is up.

### Desktop

Diff against `c147da6` is on my fork: [`asiantuntija:goose-desktop-1.46.0`](https://github.com/asiantuntija/nixpkgs/tree/goose-desktop-1.46.0) — single commit, `goose-desktop/package.nix` only.

Two notes before you test it:

- It won't build standalone on that base — `goose-cli` is 1.33.1 there and the desktop package takes `version`/`src` from it. Paired with the 1.46.0 CLI commit it builds and runs; I've had the app open on NixOS with a real session.
- It also needs a master base new enough to have `electron_43`, which the April base doesn't have. Your rebase onto fresh master covers that.

### Changes from 1.33.1

- `pnpm --dir sdk run build` before packaging — `@aaif/goose-sdk`'s package.json points at `dist/`, so vite can't resolve the workspace dep until it's built. This is roughly where the old `generate-api` script went; that script no longer exists.
- Copy `crates/goose/acp-{schema,meta}.json` in `postPatch` — `generate-schema.ts` resolves them two levels above `ui/`, outside our `src`.
- `goose` replaces `goosed` in `resources/bin`; the app spawns `goose serve` now.
- Patch `gooseServe.ts` to inject the real binary path. Under a system electron `process.resourcesPath` points at electron's own resources dir, and unlike 1.33.x the `GOOSE_BINARY` env override is rejected in packaged mode — hence a source patch rather than a wrapper `--set`. I'm going to raise that upstream as a distro-packaging issue; if it's accepted this can go back to being a wrapper env var.
- electron 41 → 43 (upstream declares 43.3.0, nixpkgs `electron_43` is 43.2.0 — same major). The app has no native node modules, so no ABI concerns.
- Dropped the lightningcss pin, no longer in the lockfile. rollup / esbuild / tailwind-oxide pins are unchanged in both version and hash.
- `passthru.tests.smoke` runs `goose --version` instead of `goosed --help`.
- `pnpm_10.override { nodejs-slim = nodejs; }` instead of `{ inherit nodejs; }`, which clears the `pnpm: Override nodejs-slim instead of nodejs` evaluation warning.

### Maintainers

Happy to co-maintain — I've added a `maintainers/maintainer-list.nix` entry for `asiantuntija` and added myself to `goose-cli`'s `meta.maintainers` in #552895. Since `goose-desktop` inherits that list, folding my CLI commit in should pick it up automatically; if you'd rather list maintainers explicitly on the desktop package, `asiantuntija` works once that entry exists.

Disclosure per the automation/AI policy: prepared with assistance from Claude (claude.ai).
