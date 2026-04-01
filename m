From: "dev-komenzar" <dev-komenzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logseq: fails to start with "ReferenceError: regexpCode is not defined" (ajv typo introduced during build)
Date: Wed, 01 Apr 2026 13:25:55 +0000
Message-ID: <505694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505694
X-GitHub-Login: dev-komenzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Logseq 0.10.15 on nixpkgs-unstable fails to start with the following error:
```
App threw an error during load
ReferenceError: regexpCode is not defined
    at Object.<anonymous> (.../logseq-0.10.15/share/logseq/resources/app/node_modules/ajv/dist/compile/codegen/code.js:155:22)
```
## Root Cause

In the built package, `node_modules/ajv/dist/compile/codegen/code.js` line 152 reads:
```js
function regeypCode(rx) {   // ← typo: "regeypCode"
    return new _Code(rx.toString());
}
exports.regexpCode = regexpCode;  // ← references "regexpCode" which is not defined
```
The function is named `regeypCode` (typo) but exported as `regexpCode`, causing a `ReferenceError` at load time.

The upstream ajv 8.17.1 source has the correct spelling (`function regexpCode`), so this typo is introduced during the nixpkgs build process (possibly by yarn/node dependency resolution or patching).

- Upstream source: https://unpkg.com/ajv@8.17.1/dist/compile/codegen/code.js (correct `regexpCode`)
- TypeScript source: https://github.com/ajv-validator/ajv/blob/v8.17.1/lib/compile/codegen/code.ts#L167 (correct `regexpCode`)

## Steps To Reproduce
```bash
nix run nixpkgs#logseq
```
## Expected behavior

Logseq starts normally.

## Workaround

Override with `postFixup` to fix the typo:
```nix
logseq = prev.logseq.overrideAttrs (old: {
  postFixup = (old.postFixup or "") + ''
    find $out -name 'code.js' -path '*/ajv/dist/compile/codegen/*' \
      -exec sed -i 's/function regeypCode/function regexpCode/' {} \;
  '';
});
```
## Additional context

- `nixos-version`: 26.05.20260223.2fc6539 (Yarara)
- `logseq` version: 0.10.15
- Electron version: 41.0.2

## Notify maintainers

@TomaSajt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505694
