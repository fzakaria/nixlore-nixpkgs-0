From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-ge-bin: package is not self-contained, breaking non-Steam usage
Date: Sun, 28 Jun 2026 17:47:01 +0000
Message-ID: <536380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536380
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `proton-ge-bin` package in nixpkgs is not a self-contained Proton distribution. It contains only symlinks to the source repository and lacks critical components required for standalone usage outside of Steam.

Specifically:

1. **No `dist/` directory** — The package symlinks to `files/`, but GE-Proton expects binaries in `dist/bin/wine64`, `dist/lib/wine/`, etc. This causes `No such file or directory` errors when trying to run `wine64` directly.
2. **Empty `protonfixes/`** — The `protonfixes` directory is a symlink to the source, but the actual game-specific fixes are not populated. This breaks `umu-launcher`'s ability to apply game-specific patches (e.g. for `umu-heroesofnewerthreborn`).
3. **Broken RUNPATH** — Even when `wine64` is found, it has an empty `RUNPATH` (related to NixOS/nixpkgs#461890), so it cannot find system libraries like `libfreetype.so.6`.

The package only works when launched through Steam, which provides the FHS environment and library paths that the package itself lacks. This makes `proton-ge-bin` unusable with `umu-launcher`, `protontricks`, or direct Wine execution.

### Steps to reproduce

1. Install `proton-ge-bin`:
   ```nix
   environment.systemPackages = with pkgs; [ proton-ge-bin ];
   ```

2. Try to find `wine64`:
   ```bash
   find /nix/store/*-proton-ge-bin-*/ -name "wine64"
   # Returns nothing
   ```

3. Try to run a game via `umu-launcher` with a `GAMEID` that has protonfixes:
   ```bash
   GAMEID=umu-heroesofnewerthreborn \
   PROTONPATH=/nix/store/*-proton-ge-bin-GE-Proton11-1-steamcompattool \
   nix-shell -p umu-launcher --run "umu-run ./game.exe"
   ```
   Result: `ProtonFixes` cannot apply fixes, `winetricks` fails, game crashes.

4. Try to run wine directly:
   ```bash
   /nix/store/*-proton-ge-bin-*/files/bin/wine64 --version
   # Error: Wine cannot find the FreeType font library
   ```

### Expected behaviour

The `proton-ge-bin` package should be a complete, self-contained Proton distribution that works outside of Steam, similar to how it's distributed on the upstream GitHub releases. It should include:

- All binaries in the expected directory structure (`dist/bin/wine64`, `dist/lib/wine/`, etc.)
- Populated `protonfixes/` with game-specific fixes
- Proper `RUNPATH` for finding system libraries
- Version metadata

Alternatively, if the package is intentionally designed only for Steam usage, the package description should clearly state this limitation and recommend `wineWowPackages.full` or manual Proton installation for standalone usage.

### Screenshots

_No response_

### Relevant log output

```console
$ ls -la /nix/store/*-proton-ge-bin-GE-Proton11-1-steamcompattool/
lrwxrwxrwx ... filelock.py -> /nix/store/...-source/filelock.py
lrwxrwxrwx ... files -> /nix/store/...-source/files
lrwxrwxrwx ... proton -> /nix/store/...-source/proton
lrwxrwxrwx ... protonfixes -> /nix/store/...-source/protonfixes
...

$ readelf -d /nix/store/*-proton-ge-bin-*/files/bin/wine64 | grep RUNPATH
# (empty — no RUNPATH entries)

$ find /nix/store/*-proton-ge-bin-*/ -name "wine64"
# (no results)

ProtonFixes[...] INFO: Installing winetricks gdiplus
ProtonFixes[...] INFO: Using winetricks verb "gdiplus"
mktemp: failed to create directory via template '/tmp/nix-shell-XXXXX-0/winetricks.XXXXXXXX': No such file or directory
warning: temporary directory: '' ; does not exist
ProtonFixes[...] WARN: Winetricks failed running verb "gdiplus" with status 1.
```

### Additional context

This issue is related to NixOS/nixpkgs#461890 (Wine RUNPATH broken after staging-next merge), but is a separate package-quality issue. Even if #461890 is fixed, the package would still lack `dist/` and populated `protonfixes/`.

The package name suggests it's a binary distribution of GE-Proton, but the actual contents are just symlinks to the source repository. This is misleading for users who expect a drop-in replacement for the upstream tarball.

**Workaround:** Users can download the GE-Proton release manually from https://github.com/GloriousEggroll/proton-ge-custom/releases and extract it to `~/.local/share/Steam/compatibilitytools.d/` or use it directly with `umu-launcher`. This works correctly but defeats the purpose of having the package in nixpkgs.

**Impact:** This breaks the entire non-Steam Proton workflow on NixOS. Users who want to run Windows games via `umu-launcher` (the recommended way for non-Steam games) cannot use the packaged `proton-ge-bin` and must resort to manual installation.

## Disclosure

This issue was drafted with assistance from an LLM (Qwen 3.7) based on manual debugging and log analysis performed by the author. All technical details, logs, reproduction steps, and conclusions were verified by the author before submission. The author takes full responsibility for the accuracy of this report.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.3494.714a5f8c4ead`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/crc4rhl4npa1x8fybw8dy8kdwdqj0m64-nixos-26.05/nixos`

### Notify maintainers

@Gliczy
@NotAShelf
@Scrumplex
@Shawn8901

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536380
