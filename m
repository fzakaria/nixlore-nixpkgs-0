From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: improve build determinism
Date: Sun, 18 Oct 2026 13:45:24 +0000
Message-ID: <575372.c6250650373@nixpkgs.nixlore.dev>
In-Reply-To: <575372@nixpkgs.nixlore.dev>
References: <575372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575372#issuecomment-6250650373
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And with overlays added to confirm the fix with Git built with `withBreakingChanges = true`, plus a couple of extra overlays to back-apply parts of #573962 and #567405 that are necessary for Git to build in this environment but which haven't yet made it out of staging:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · f20cd90e28fe0403873f473b29e42662cd86e8c4 → 1cd3ab4557e2d49fdcd69b28d87f355da27c0fdb

Expand this for a reproducible command.
```sh
npb --base f20cd90e28fe0403873f473b29e42662cd86e8c4 --head 1cd3ab4557e2d49fdcd69b28d87f355da27c0fdb --overlay 'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }' --overlay 'final: prev: { gitMinimal = final.git.override { withManual = false; osxkeychainSupport = false; pythonSupport = false; perlSupport = false; withpcre2 = false; cargo = final.cargo.override { auditable = false; }; curl = if final.stdenv.hostPlatform.isFreeBSD then final.curlMinimal else final.curl; }; }' --overlay 'final: prev: { pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: { hatch-vcs = pyprev.hatch-vcs.overridePythonAttrs { doCheck = false; }; }) ]; }' -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 2 packages
- `bluebubbles`
- `simple-live-app`

🚫 → ✅ · 72 packages (55 unique)
- `alisthelper`
- `badgemagic-app`
- `butterfly`
- `chameleonultragui`
- `commet-chat`
- `convertall`
- `cwtch-ui`
- `ente-auth`
- `finamp`
- `firmware-updater`
- `fladder`
- `flet-client-flutter`
- `fluffychat-web`
- `fluffychat`
- `flutter329` = `flutterPackages.v3_29` = `flutterPackages-bin.v3_29`
- `flutter332` = `flutterPackages.v3_32` = `flutterPackages-bin.v3_32`
- `flutter335` = `flutterPackages.v3_35` = `flutterPackages-bin.v3_35`
- `flutter338` = `flutterPackages.v3_38` = `flutterPackages-bin.v3_38`
- `flutter341` = `flutterPackages.v3_41` = `flutterPackages-bin.v3_41`
- `flutter344` = `flutterPackages.v3_44` = `flutterPackages-bin.v3_44`
- `flutter` = `flutter347` = `flutterPackages.v3_47` = `flutterPackages.stable` = `flutterPackages-bin.v3_47` = `flutterPackages-bin.stable`
- `gopeed`
- `hover`
- `interstellar`
- `intiface-central`
- `jellyflix`
- `kazumi`
- `kelivo`
- `libretrack`
- `localsend.tests.localsend`
- `localsend`
- `mangayomi`
- `mhabit`
- `musicpod`
- `nordvpn`
- `oneanime`
- `onyx`
- `pana.tests.json-output`
- `pana.tests.usage`
- `pana`
- `pied`
- `piliplus`
- `plezy`
- `proxypin`
- `quickgui`
- `recon`
- `rustdesk-flutter`
- `saber`
- `server-box`
- `sideswap`
- `sly`
- `tts-mod-vault`
- `windsend`
- `wox`
- `yubioath-flutter`
