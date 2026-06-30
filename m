From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Tue, 30 Jun 2026 20:09:38 +0000
Message-ID: <537169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes: https://github.com/NixOS/nixpkgs/pull/523360

## Summary

- Update `vue-language-server` from `3.2.9` to `3.3.6`.
- Add a package-local `update.sh` that reads upstream `package.json` `packageManager` and syncs the pnpm recipe metadata.
- Move the recipe from insecure pnpm 10.34.0 metadata to pnpm 11 metadata required by upstream.

## Automating pnpm recipe

`updateScript` now reads upstream `package.json` `packageManager` and syncs pnpm recipe metadata.
This prevents a stale `pnpm_10` recipe when upstream requires pnpm 11.

Before:

```text
package.json: packageManager = pnpm@11.1.1
package.nix: pnpm_10 + fetcherVersion 3
```

After `updateScript`:

```text
package.nix: pnpm_11 + nodejs-slim_22 + fetcherVersion 4
hashes refreshed
package builds
```

## pnpm 11 issues

pnpm 11 exposed missing `pkg.pr.new` integrities in the upstream lockfile.
The recipe patches those exact integrities locally so pnpm verification stays enabled rather than disabling checks.

If that's too much for one PR, I can split the update/build fix and the metadata-sync updater into separate PRs.

## Verification

```text
nix-shell maintainers/scripts/update.nix --argstr package vue-language-server --argstr skip-prompt true
nix-build -A vue-language-server --no-out-link
nix eval --raw -f . vue-language-server.version
nix-shell -p shellcheck --run 'shellcheck pkgs/by-name/vu/vue-language-server/update.sh'
```

Codex was used to help with code implementation and PR drafting, but all work was reviewed and edited by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537169
base-commit: a263060feafdfdb5d1d70b53b04d5bb810b13cf1
