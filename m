From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Tue, 29 Sep 2026 22:51:29 +0000
Message-ID: <431117.r5359457942@nixpkgs.nixlore.dev>
In-Reply-To: <431117@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#pullrequestreview-5359457942
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux with nixpkgs e158d9e, whose winetricks and wine packaging match current master (only wine-staging's version differs). In short: the patch is already upstream, the PR has a conflict, and the defaults help one setup while breaking another. #338367 itself is only half fixed on master.

**What changed since this PR was opened**

- winetricks 20260125 (on master since 88e1287, also on release-26.05) already contains Winetricks/winetricks@1d441b4: 20260125 is 72 commits ahead of it and 0 behind. Added to master's winetricks, the `fetchpatch` fails in patchPhase with `Reversed (or previously applied) patch detected!` … `2 out of 2 hunks ignored`.
- `postInstall` now uses `wrapProgram` instead of the `sed -e '2i …'` that the defaults are added to.
- `wine/base.nix` only wraps `wine` (moving the binary to `.wine`) with `gstreamerSupport`, i.e. in the `*Full` variants. `wineserver` is never wrapped.

**Runs.** winetricks 20260125 with `wineWow64Packages.minimal` and `.full` (wine 11.0), each in a throwaway prefix with only that wine on `PATH` (as with `nix shell`), verb `win10`:

1. `minimal`, no patch (the issue's reproducer): WoW64 style `new`, the "new wow64 mode" warning from the issue's expected behavior, and `win10` is applied.
2. `full`, no patch: the wrapper script has no ELF arch, so the style is `unknown` and `WINE_ARCH` ends up empty (traced), and it fails:
   ```
   warning: Unknown file arch of /nix/store/…-wine-wow64-11.0/bin/wine.
   warning: WoW64 type could not be detected.
   warning: wine cmd.exe /c echo '%AppData%' returned empty string, error message ""
   ```
   The last line is the message quoted in the issue thread.
3. `full` with `WINE_BIN=<wine>/bin/.wine`: style `new`, and `win10` is applied.

**The PR's defaults.** `/run/current-system/sw` is a `buildEnv`, so for a system-wide wine I built one the same way (`pathsToLink = [ "/bin" ]`, `ignoreCollisions = true`) and pointed `WINE_BIN` and `WINESERVER_BIN` at it:

4. System-wide `full`: works (style `new`, `win10` applied), since `buildEnv` does link `.wine`.
5. System-wide `minimal`: works through winetricks' own fallback, but prints `od: …/bin/.wine: No such file or directory`.
6. No wine in `environment.systemPackages` (`nix shell`, `nix profile`, home-manager, Nix on another distro), where both paths are missing, simulated by pointing both variables at nonexistent paths with only `minimal` on `PATH`: the style is `unknown`, winetricks picks `wine64` (the original symptom) and fails with the same "returned empty string" error. This is with `minimal`, which works on master today.

So on master the issue is left only for the `*Full` variants, and the defaults fix it only when that wine is in `environment.systemPackages`. For anyone without a wine there, they turn a working `minimal` into the original failure, which is @artemist's point about user profiles, now with a test.

A direction that follows from these results, which I haven't tested: when `WINE_BIN` is unset, resolve the `wine` found on `PATH` and use the `.wine` next to it if there is one. That's what @vs49688's workaround in the issue does by hand. `WINESERVER_BIN` needs no default, since `wineserver` is never wrapped.

Not verified: of the `*Full` variants only `full` was run, the others are from reading `wine-packages.nix` and `base.nix`; `staging` only by inspecting its binaries; `stable`, `base` and `wayland` only from `base.nix`. The runs used a verb rather than the GUI from the issue's reproducer.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).
