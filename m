From: "tbontb-iaq" <tbontb-iaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode : Syntax highlighting broken for all languages
Date: Mon, 07 Sep 2026 11:23:22 +0000
Message-ID: <560776.c5569887181@nixpkgs.nixlore.dev>
In-Reply-To: <560776@nixpkgs.nixlore.dev>
References: <560776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560776#issuecomment-5569887181
X-GitHub-Login: tbontb-iaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the exact regression source in the package derivation. In `pkgs/applications/editors/vscode/generic.nix` (unstable, nixpkgs rev `c043004d1c69`), the `postPatch` phase does:
```nix
packed="resources/app/node_modules.asar"
unpacked="resources/app/node_modules"
asar extract "$packed" "$unpacked"
# ... sudo-prompt substitutes ...
rm -rf "$packed"
ln -rs "$unpacked" "$packed"      # node_modules.asar -> node_modules
rm -rf "resources/app/node_modules.asar.unpacked"   # <-- regression
```
Upstream VS Code >= 1.129 (back when node_modules moved back into app.asar) hardcodes the unpacked directory at runtime — from `workbench.desktop.main.js`:
```js
var vte="vs/../../node_modules.asar", qPt="vs/../../node_modules.asar.unpacked"
// and on Linux:
this._environmentService.isBuilt ? "node_modules.asar.unpacked" : "node_modules"
```
`vscode-oniguruma`'s `onig.wasm` (and `@vscode/ripgrep-universal`'s `rg`) ship in that `node_modules.asar.unpacked/` directory in the official tarball. Deleting it leaves the runtime looking for a path that no longer exists → `ERR_FILE_NOT_FOUND` for `onig.wasm` → TextMate tokenization dies for every language, which matches the reporter's log (`textMateTokenizationFeatureImpl.ts:411 ... onig.wasm net::ERR_FILE_NOT_FOUND`).

Evidence on an installed system:
- Broken package (`vscode-1.136.1`, unstable): `lib/vscode/resources/app/node_modules.asar.unpacked` absent, highlighting dead.
- Old package (`vscode-1.133.0`, release-26.05, which does not have that `rm -rf` line): directory present, highlighting fine.
- Workaround (verified working, builds clean, `onig.wasm` and `rg` reachable at the hardcoded paths):
```nix
vscode = pkgs.vscode.overrideAttrs (old: {
  postPatch = old.postPatch + ''
    ln -s node_modules resources/app/node_modules.asar.unpacked
  '';
});
```
(A symlink is enough; no need to `rm -rf` first on Linux since the broken build no longer creates that directory at all — the `rm -rf` in the workaround above is only needed on macOS/darwin where the official layout still ships it.)

Fix on the nixpkgs side would be to drop or replace the `rm -rf "resources/app/node_modules.asar.unpacked"` line — keeping the directory (or the symlink) also matters for `vscodeRipgrep` since `nodeModulesPath` for >= 1.129 on darwin already points at `node_modules.asar.unpacked`.
