From: "daiaji" <daiaji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: bundled wine-mono 10.0.0 does not match wine 11.0's hardcoded requirement (10.4.1)
Date: Sun, 23 Aug 2026 19:49:41 +0000
Message-ID: <555837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555837
X-GitHub-Login: daiaji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Every newly created Wine prefix pops up the "Wine Mono Installer" dialog: the wine-mono MSI bundled with the wine 11.0 package (10.0.0) does not match the version hardcoded in the wine 11.0 binaries (10.4.1). The bundled wine-gecko 2.47.4 does match, so only the mono dialog appears. The store copy of the MSI is effectively dead weight, and every new prefix requires clicking through a GUI download (or gets no mono at all).

Evidence:

- Wine 11.0 hardcodes the required version in two places:
  - `dlls/mscoree/mscoree_private.h:48`: `#define WINE_MONO_VERSION "10.4.1"`
  - `dlls/appwiz.cpl/addons.c:59`: `#define MONO_VERSION "10.4.1"`
- Verifiable on the installed binary:

  ```console
  $ strings /nix/store/3k4ivwlmaixhlaj2v9ns1ihxh2s93qw6-wine-wow64-11.0/lib/wine/x86_64-windows/appwiz.cpl | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$'
  2.47.4
  10.4.1
  ```

- But `pkgs/applications/emulators/wine/sources.nix` (`stable.mono`) pins `10.0.0`:

  ```nix
  mono = fetchurl rec {
    version = "10.0.0";
    url = "https://dl.winehq.org/wine/wine-mono/${version}/wine-mono-${version}-x86.msi";
    hash = "sha256-26ynPl0J96OnwVetBCia+cpHw87XAS1GVEpgcEaQK4c=";
  };
  ```

### Steps to reproduce

1. `nix shell nixpkgs#wineWow64Packages.stableFull`
2. `WINEPREFIX=~/test-prefix WINEARCH=win64 wineboot -i` (with a display)
3. The "Wine Mono Installer" dialog appears; `drive_c/windows/mono` is not populated.

### Expected behaviour

`wineboot -i` silently installs the bundled wine-mono into the new prefix (as it already does for wine-gecko), without any dialog.

### Additional context

- Root cause: the stable updateScript only bumps the wine tarball, never mono/gecko (see discussion in #201917). The mismatch was introduced by #484145 (wine 10.0 -> 11.0). Same class of bug as #78309 (wine 4.0.2 era).
- No duplicate reports found for wine 11.0 (searched open/closed issues and PRs, including comments on #484145).
- Workaround: place the correct MSI into wine's cache lookup path, after which `wineboot -i` installs it silently:

  ```console
  $ wget -P ~/.cache/wine https://dl.winehq.org/wine/wine-mono/10.4.1/wine-mono-10.4.1-x86.msi
  ```

- Suggested fix: bump `stable.mono` in `pkgs/applications/emulators/wine/sources.nix` to `10.4.1` with `hash = "sha256-Bx9LKIfhyXoR15H/PWW+lCnu1t7EwnCIiL/VRro1jiM="` (verified via `nix store prefetch-file https://dl.winehq.org/wine/wine-mono/10.4.1/wine-mono-10.4.1-x86.msi`).
- Disclosure: this report was drafted with AI assistance; all version evidence was reproduced locally by the submitter.

### System metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.05 (Yarara), 26.05.20260814.02e0898`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/59dplmjwps2sp73fkvlm3ad8jgpm0j0v-source`
```

### Notify maintainers

@avnik @bendlas @jmc-figueira @kira-bruneau @raskin @reckenrode

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555837
