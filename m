From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 06:29:06 +0000
Message-ID: <511735.c5300942749@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5300942749
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working 1.46.0 bump for `goose-cli` — built, full test suite, `nixpkgs-review` clean on x86_64-linux — and wanted to coordinate rather than open something conflicting. Since this PR has been open a while, I've opened #552895 covering just the CLI half. Happy to close it if you'd rather take this one to 1.46.0 yourself.

### Things that changed above 1.33.x

These will affect this PR whenever it moves forward:

- Upstream removed the `goose-server` crate, so there's no `goosed` binary any more. `cargoBuildFlags` needs adjusting, and `goose-desktop`'s bundled-`goosed` approach needs rethinking — the app now spawns `goose serve`.
- The Xenova tokenizer pre-fetch is dead code since the move to tiktoken-rs.
- Roughly 15 `checkFlags` entries reference tests that no longer exist.
- The ACP test binaries hit a rustc query-depth overflow. Fixed upstream in aaif-goose/goose#<your merged PR>, shipped in 1.46.0.
- A few tests race on process-global state under parallel execution: aaif-goose/goose#11059, aaif-goose/goose#11262.

### `goose-desktop`

I have this working at 1.46.0, based on your derivation. The deltas are:

- an sdk build step (`pnpm --dir sdk run build`) before packaging
- copying the ACP schema files, which `generate-schema.ts` resolves outside `ui/`
- `goose` replacing `goosed` in `resources/bin`
- a patch to `gooseServe.ts` so backend path resolution works under a system electron — `process.resourcesPath` points at electron's own resources, and `GOOSE_BINARY` is rejected in packaged mode
- electron 41 → 43

It's your package, so I'd rather hand you that diff than open a competing init. Let me know what's most useful.

---

Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): prepared with assistance from Claude (claude.ai).
