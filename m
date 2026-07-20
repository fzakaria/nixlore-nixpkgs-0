From: "kenis0225" <kenis0225@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: 1.129.1 fails to build on aarch64-darwin (ripgrep path moved to node_modules.asar.unpacked)
Date: Mon, 20 Jul 2026 03:22:46 +0000
Message-ID: <543690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543690
X-GitHub-Login: kenis0225
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`vscode` 1.129.1 fails to build on `aarch64-darwin` during `patchPhase`:
```
chmod: cannot access 'Contents/Resources/app/node_modules/@vscode/ripgrep-universal/bin/darwin-arm64/rg': No such file or directory
```
## Steps To Reproduce

1. On aarch64-darwin, try to build `vscode` from current `nixpkgs-unstable` (after https://github.com/NixOS/nixpkgs/pull/543150):
```bash
nix build nixpkgs#vscode
```
2. Observe failure in `patchPhase`.

## Expected behavior

`vscode` builds successfully on Darwin, as it did for 1.127.0.

## Additional context

### Root cause

In VS Code **1.129.1**, the bundled ripgrep binary on Darwin is under:
```
Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep-universal/bin/darwin-arm64/rg
```
But `pkgs/applications/editors/vscode/generic.nix` still assumes that for versions `>= 1.94.0` the path is:
```
Contents/Resources/app/node_modules/@vscode/ripgrep-universal/bin/...
```
Relevant logic:
```nix
nodeModulesPath =
  if stdenv.hostPlatform.isDarwin then
    if lib.versionAtLeast vscodeVersion "1.94.0" then
      "Contents/Resources/app/node_modules"
    else
      "Contents/Resources/app/node_modules.asar.unpacked"
```
Confirmed by inspecting the upstream zip:

- **1.127.0** (works): `rg` is under `node_modules/@vscode/ripgrep-universal/...`
- **1.129.1** (broken): `rg` is under `node_modules.asar.unpacked/@vscode/ripgrep-universal/...`

### Related

- Introduced by version bump: https://github.com/NixOS/nixpkgs/pull/543150 (`vscode: 1.127.0 -> 1.129.1`)
- That PR was only marked tested on `x86_64-linux`, not Darwin
- Packages using the same generic builder (e.g. `code-cursor`) may hit the same issue

### Possible fix

For Darwin + VS Code `>= 1.129.0`, point `nodeModulesPath` back at `Contents/Resources/app/node_modules.asar.unpacked`, or otherwise resolve the ripgrep path from the actual location in the app bundle.

### Notify maintainers

@NixOS/vscode

---

- system: `"aarch64-darwin"`
- host os: `Darwin 25.3.0, macOS 26.3`
- multi-user?: `yes`
- sandbox: `no`
- version: nix with flakes
- channels(root): N/A (flake / nixpkgs-unstable)
- nixpkgs: post-`feffe087` (`vscode: 1.127.0 -> 1.129.1`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543690
