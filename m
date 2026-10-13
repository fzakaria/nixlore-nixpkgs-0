From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Tue, 13 Oct 2026 20:50:46 +0000
Message-ID: <569770.c6154938051@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6154938051
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the helpful reviews and suggestions!

@GaetanLepage No worries at all, and thanks for reaching out! Since this PR also includes `opencode-desktop2`, I've folded in the improvements from your branch (`updateScript` version regex and schema handling) here. If you're happy with that, we can keep this one and close #572946.

@MattSturgeon @delafthi Pushed an update addressing your notes:
- **Derivation attribute for `node_modules`**: Switched from `${finalAttrs.passthru.node_modules}` to `"$node_modules"` in `configurePhase` for both CLI and Desktop packages.
- **Priority comment**: Added an explanatory comment on `priority = 6` explaining the coexistence with v1's `/bin/opencode` binary and completions.
- **Schema exports**: Installed `cli.json`, symlinked `config.json` (as an alias for Home Manager), and installed upstream's static `theme.json` from `packages/web/public/theme.json`, exporting all three via `passthru.jsonschema`.
- **Update script**: Added `--version-regex "^v(2\..*)$"` to `nix-update-script`.
- **`node_modules` hash**: Left the per-platform hashes for now because it directly matches upstream's official flake (`nix/hashes.json`), avoiding downloading Windows binaries. But let me know if the team has a strong preference for a single `--cpu=* --os=*` hash instead—happy to adapt either way!
