From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage: workspace run-scripts resolve binaries from the parent's PATH instead of the workspace's own node_modules/.bin
Date: Mon, 14 Sep 2026 04:56:17 +0000
Message-ID: <563090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563090
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When an npm workspaces project's root build script invokes `npm run <script> --workspace <ws>`, the workspace script resolves binaries from the ambient `PATH` instead of the workspace's own `node_modules/.bin`.

This breaks any workspaces project where the root and a workspace pin different major versions of the same tool — a common setup, e.g. the root uses `vite@5` (via vitest) while a `ui/` workspace builds with `vite@7`: the nested workspace script silently runs the *root's* binary and typically crashes on the version mismatch.

### Root cause (analysis)

`node-npm-build-npm-package-logic.patch` (applied to every nixpkgs nodejs) rewrites `@npmcli/run-script`'s `set-path.js` when `NIX_NODEJS_BUILDNPMPACKAGE` is set (which `npmConfigHook` always sets):
```js
const pathArr = process.env['NIX_NODEJS_BUILDNPMPACKAGE'] ? [nodeGypPath, PATH] : [];
```
(`binPaths` and ancestor `.bin` dirs are still appended after — it is this rewritten initializer that hoists the whole ambient `PATH` to the front.)

Upstream npm order is `[...binPaths, ...every ancestor node_modules/.bin, nodeGypPath, PATH]` — the script's own `.bin` entries always win. With the patch, the **whole ambient `PATH` is moved ahead of `binPaths` and every ancestor `node_modules/.bin`**. In a nested `npm run --workspace`, the ambient `PATH` is the *parent* script's already-assembled `PATH`, which contains the parent's `node_modules/.bin` — so the parent's binaries shadow the workspace's.

### Steps to reproduce

Any nixpkgs nodejs works; the build sandbox is not required — the bug is in run-script `PATH` assembly. Tested at nixpkgs master `f9df55dbbace` with `nodejs` 24.19.0.
```bash
mkdir -p mre/ws mre/external-bin && cd mre
cat > package.json <<'JSON'
{
  "name": "mre-root", "private": true, "workspaces": ["ws"],
  "scripts": { "check": "npm run check --workspace ws" },
  "devDependencies": { "semver": "^5.0.0" }
}
JSON
cat > ws/package.json <<'JSON'
{
  "name": "ws", "private": true,
  "scripts": { "check": "command -v semver" },
  "devDependencies": { "semver": "^7.0.0" }
}
JSON
printf '#!/bin/sh\necho SHADOWED-BY-OUTER-PATH\n' > external-bin/semver
chmod +x external-bin/semver

NP=$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/f9df55dbbace#nodejs)/bin
env PATH="$NP:$PWD/external-bin:/bin" npm install
env PATH="$NP:$PWD/external-bin:/bin" npm run check
# → /…/ws/node_modules/.bin/semver    (correct: workspace bin wins)
env PATH="$NP:$PWD/external-bin:/bin" NIX_NODEJS_BUILDNPMPACKAGE=1 npm run check
# → /…/external-bin/semver            (wrong: ambient PATH shadows the workspace bin)
```
`external-bin/semver` stands in for whatever the parent injected into `PATH` — inside `buildNpmPackage` that is the root `node_modules/.bin` (e.g. `vite@5` shadowing a `ui/` workspace's `vite@7`).

### Expected behaviour

Workspace run-scripts resolve binaries from their own `node_modules/.bin` first (upstream npm behavior), regardless of `NIX_NODEJS_BUILDNPMPACKAGE`.

### Additional context

- Affects current master's `node-npm-build-npm-package-logic.patch` and, to my knowledge, every nodejs major carrying it; I verified 24.19.0 (see steps above).
- Only manifests with npm workspaces + nested run-scripts where the root and a workspace use different versions of the same binary name.
- Real-world case: packaging [TontineTrust/codegraph](https://github.com/TontineTrust/codegraph) with `buildNpmPackage` (workspaces: root `vite@5` via vitest, `ui/` workspace `vite@7` + `@sveltejs/vite-plugin-svelte@6`), `npm run build --workspace ui` ran `vite@5` and crashed inside `vite-plugin-svelte@6`. Editing the vendored patch to only prepend `nodeGypPath` (keeping `PATH` in npm's original trailing position) makes the full upstream build chain build cleanly in the sandbox. A pull request with this fix is forthcoming.

### Notify maintainers

cc @winterqt

---

Prepared with AI assistance (OpenCode agent, GLM-5.3); I have run and verified every reproduction step and analysis claim above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563090
