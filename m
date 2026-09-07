From: "psjg" <psjg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warp-terminal (darwin): 7zz-extracted APFS DMG breaks code-signing seal, app reports "damaged"
Date: Mon, 07 Sep 2026 15:08:04 +0000
Message-ID: <560915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560915
X-GitHub-Login: psjg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Disclosure (per the Nixpkgs Automation/AI policy):** this report was drafted
by Claude Code (Claude Sonnet 5), an LLM-based AI tool, while troubleshooting
a broken Warp install on my machine. The commands under "Steps to reproduce"
and the code-signing findings were actually executed (by the tool, with my
oversight and against my real system) and I've reviewed the output and the
reasoning connecting it to the stated root cause; I stand behind that part.
The "Possible fixes" section is the tool's suggestion -- I have not verified
either fix against the actual nixpkgs darwin build sandbox.

## Describe the bug
`warp-terminal` on darwin (aarch64-darwin, also likely x86_64-darwin) produces
a `Warp.app` whose deep code signature is invalid, even though the top-level
signature looks fine. macOS refuses to launch it: "Warp.app is damaged and
can't be opened."

## Steps to reproduce
```sh
nix build --impure github:NixOS/nixpkgs/nixpkgs-unstable#legacyPackages.aarch64-darwin.warp-terminal \
  --no-link --print-out-paths
# then, against the pristine build output (no nix-darwin app-linking involved):
codesign --verify --deep --strict -vvvv <result>/Applications/Warp.app
# => invalid signature (code or signature have been modified)
#    In architecture: arm64
```
A shallow check does not show the problem:
```sh
codesign -dv <result>/Applications/Warp.app
# => reports a clean signature, real TeamIdentifier (2BBY89MBSN), no complaints
```
Only `--deep --strict` (or macOS's own launch-time Hardened Runtime/AMFI
check) catches it, which is why this surfaces as "damaged" specifically for
users who launch the built app directly rather than running `codesign -dv`.

## Root cause (as far as I can tell)
`pkgs/by-name/wa/warp-terminal/package.nix`, darwin branch:
```nix
darwin = stdenvNoCC.mkDerivation (finalAttrs: {
  # Warp.dmg is APFS formatted, which is unsupported by undmg
  nativeBuildInputs = [ _7zz ];
  installPhase = ''
    mkdir -p $out/Applications
    cp -r *.app $out/Applications
  '';
});
```
Warp ships an APFS-formatted DMG. `undmg` can't read APFS, so the derivation
extracts it with `_7zz` (7-Zip) instead. 7-Zip's APFS reader appears not to
preserve whatever the deep code-signing seal depends on (likely extended
attributes, resource forks, or exact symlink representation), so the
extracted `.app` fails `codesign --verify --deep --strict` while still
carrying Apple's real signature metadata at the top level -- which is what
makes it read as "damaged" (a broken real signature) rather than
"unidentified developer" (no signature).

Warp's Hardened Runtime entitlement (`flags=0x10000(runtime)`) makes macOS
enforce this deep seal strictly at launch via AMFI. Apps without Hardened
Runtime tolerate the same 7z-extraction treatment silently, which is
presumably why this hasn't been caught before for other DMG-packaged darwin
apps using the same `_7zz` fallback pattern.

## Expected behavior
`warp-terminal` on darwin should produce a `Warp.app` that passes
`codesign --verify --deep --strict` and launches without a Gatekeeper
"damaged" dialog.

## Possible fixes
- Extract the DMG with `hdiutil attach` (Apple's own tool, correctly
  preserves everything code-signing depends on) instead of `_7zz`, if that's
  feasible in the sandboxed nixpkgs darwin build environment.
- If `hdiutil` genuinely can't be used in the build sandbox, re-sign the
  extracted bundle ad-hoc after copy (`codesign --force --deep -s - $out/Applications/Warp.app`)
  as a fallback -- won't restore Apple's notarization, but avoids the
  "damaged, broken real signature" failure mode in favor of a working
  ad-hoc-signed app (same category macOS treats most `nix build`-linked
  GUI apps as, without launch failures).

## Metadata
```
nixpkgs revision tested: 17de0b976395537756f30a3e78f2f06e5cec89ed (nixpkgs-unstable)
warp-terminal version: 0.2026.09.02.08.27.stable_01
system: aarch64-darwin
```
## Additional context
Also observed the same `codesign --verify --deep --strict` failure on
another `_7zz`/DMG-extracted-from-APFS darwin package with Hardened Runtime
in the same environment (a separate small utility app), suggesting this
affects more than just `warp-terminal` -- any darwin package using the
`_7zz`-for-APFS-DMG fallback with a Hardened Runtime binary inside is a
likely candidate.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560915
