From: "sfriedenberg-etsy" <sfriedenberg-etsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Thu, 07 May 2026 19:32:19 +0000
Message-ID: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790
X-GitHub-Login: sfriedenberg-etsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description

On macOS, the espanso binary built by nixpkgs is ad-hoc signed using the binary's filename (`espanso`) as the code-signing identifier, with `linker-signed` flags:
```
$ codesign -dv .../Espanso.app/Contents/MacOS/espanso
Identifier=espanso
Format=app bundle with Mach-O thin (arm64)
CodeDirectory v=20400 size=133512 flags=0x20002(adhoc,linker-signed)
Info.plist=not bound
Sealed Resources=none
```
macOS TCC (the database backing System Settings → Privacy & Security → Accessibility) keys permissions partly on the signing identifier and the binary's path. With the default identifier of `espanso` and the `linker-signed` flag, every store-path change (any espanso version bump, any transitive dependency change, etc.) creates a new TCC entry — and the previously-granted Accessibility permission no longer applies.

For users running espanso from `home-manager`'s `services.espanso` module on macOS, this means:
- Each rebuild that changes espanso's store path silently breaks the daemon (the `espanso launcher` flow detects missing Accessibility, shows the welcome wizard instead of starting the daemon, exits cleanly with status 0).
- The user has to re-grant Accessibility through the wizard, often without realizing why it's prompting again.

### Proposed fix

Add a `postFixup` (or `postInstall` step on darwin) that re-signs the bundled binary with a stable identifier matching the bundle's `CFBundleIdentifier`:
```nix
postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
  /usr/bin/codesign -f -s - -i com.federicoterzi.espanso \
    "$out/Applications/Espanso.app/Contents/MacOS/espanso"
'';
```
After re-signing, the binary's signature shows:
```
Identifier=com.federicoterzi.espanso
Format=app bundle with Mach-O thin (arm64)
CodeDirectory v=20400 size=133618 flags=0x2(adhoc)
Info.plist entries=17
Sealed Resources version=2 rules=13 files=1
```
The `Identifier` is now stable, `linker-signed` is gone, the Info.plist is sealed into the signature, and Sealed Resources are populated. TCC entries created with this signature persist across rebuilds.

### Prior art

Same root cause and same fix discussed in [#148222](https://github.com/NixOS/nixpkgs/issues/148222) for iTerm2 (closed because that derivation later switched to packaging the upstream signed build). Espanso doesn't ship a signed-by-the-author binary in nixpkgs, so the same trick is needed here.

### Verification

I verified this end-to-end on aarch64-darwin (macOS Sequoia 15.7.5):

1. Override `services.espanso.package = pkgs.espanso.overrideAttrs (old: { postFixup = (old.postFixup or "") + <codesign command above>; });`
2. Rebuilt; granted Accessibility once via the welcome wizard.
3. Forced a store-path change; rebuilt; Accessibility persisted without re-prompting.

### Notes

- The codesign command runs in the build phase, not at activation time. `/usr/bin/codesign` is reachable on darwin nix builders.
- Should be platform-gated to darwin (the linux build doesn't ship an `Espanso.app` bundle).
- Alternative implementations: a separate `Tahoe`-style fixupHook that walks `$out/Applications/*.app` looking for unsigned/linker-signed binaries and re-signs them with the bundle's CFBundleIdentifier. This would help the entire ecosystem of nixpkgs darwin GUI apps with the same Accessibility prompt-loop issue.

Maintainers per `pkgs/by-name/es/espanso/package.nix`: @kimat, @n8henrie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517790
