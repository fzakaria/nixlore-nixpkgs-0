From: "frst-factbird" <frst-factbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: claude-code: wrapper's LD_LIBRARY_PATH leaks into every command Claude Code runs and breaks programs built against an older glibc
Date: Wed, 04 Nov 2026 12:18:36 +0000
Message-ID: <583171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583171
X-GitHub-Login: frst-factbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On Linux, `pkgs/by-name/cl/claude-code/package.nix` wraps the binary with `--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]}`. The wrapper exports the variable, so every command Claude Code runs (Bash tool calls and everything they start) has master's alsa-lib on its library search path, ahead of the program's own `DT_RUNPATH`. A program built against an older glibc that links `libasound.so.2` then loads master's libasound on top of that glibc and fails before `main`.

Seen with Playwright's Chromium from nixos-26.05 (glibc 2.42), run from Claude Code 2.1.316 built from master (glibc 2.44, alsa-lib 1.2.16.1). alsa-lib 1.2.16.1 binds `sqrtf@GLIBC_2.43`, which glibc 2.42's `libm.so.6` does not provide:
```
$ echo $LD_LIBRARY_PATH
/nix/store/9drcxizh69156rz75arx94jk4qsr0djn-alsa-lib-1.2.16.1/lib
$ /nix/store/d8qq42iqv9kbp4gbgmkysc3y6c7847xp-playwright-browsers/chromium-1217/chrome-linux/chrome --version
/nix/store/d8qq42iqv9kbp4gbgmkysc3y6c7847xp-playwright-browsers/chromium-1217/chrome-linux/chrome: /nix/store/b271k5m21nxl31k5rsdmvkyka1brcx1d-glibc-2.42-67/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/9drcxizh69156rz75arx94jk4qsr0djn-alsa-lib-1.2.16.1/lib/libasound.so.2)
$ env -u LD_LIBRARY_PATH /nix/store/d8qq42iqv9kbp4gbgmkysc3y6c7847xp-playwright-browsers/chromium-1217/chrome-linux/chrome --version
Chromium 147.0.7727.0
```
The browser needs nothing from the environment. autoPatchelfHook already put its own alsa-lib (1.2.15.3, built against the same glibc 2.42) in its `DT_RUNPATH`, and the inherited variable overrides it:
```
$ /nix/store/b271k5m21nxl31k5rsdmvkyka1brcx1d-glibc-2.42-67/lib/ld-linux-aarch64.so.1 --list /nix/store/zmrjrkkkigslin99bi7iyyn49kfkqd4a-playwright-chromium/chrome-linux/.chrome-wrapped | grep -E 'libasound|libm\.so'
	libasound.so.2 => /nix/store/9drcxizh69156rz75arx94jk4qsr0djn-alsa-lib-1.2.16.1/lib/libasound.so.2
	libm.so.6 => /nix/store/b271k5m21nxl31k5rsdmvkyka1brcx1d-glibc-2.42-67/lib/libm.so.6
$ env -u LD_LIBRARY_PATH /nix/store/b271k5m21nxl31k5rsdmvkyka1brcx1d-glibc-2.42-67/lib/ld-linux-aarch64.so.1 --list /nix/store/zmrjrkkkigslin99bi7iyyn49kfkqd4a-playwright-chromium/chrome-linux/.chrome-wrapped | grep -E 'libasound|libm\.so'
	libasound.so.2 => /nix/store/jybk8ij7njipa3q4gsh3sbnggqiahgkc-alsa-lib-1.2.15.3/lib/libasound.so.2
	libm.so.6 => /nix/store/b271k5m21nxl31k5rsdmvkyka1brcx1d-glibc-2.42-67/lib/libm.so.6
```
As a result, browser tooling in a project pinned to nixos-26.05 cannot start Chromium from Claude Code: Playwright fails with the loader error above, and the Rust `headless_chrome` crate reports it as a launch timeout. Any other program that links libasound against a glibc older than 2.43, Nix-built or not, would fail the same way.

### Steps to reproduce

1. On Linux, install `claude-code` from master. Its wrapper exports the variable: `grep LD_LIBRARY_PATH "$(readlink -f "$(command -v claude)")"`.
2. In a Claude Code session, have the Bash tool run `"$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-26.05#playwright-driver.browsers)"/chromium-*/chrome-linux/chrome --version`.
3. It fails with the error above. Prefixed with `env -u LD_LIBRARY_PATH`, it prints the version.

### Expected behaviour

The libraries Claude Code needs for itself stay out of the environment of the commands it runs.

### Additional context

The binary uses ALSA in two places. The runtime appears to dlopen `libasound.so.2` / `libasound.so` by name: the strings sit with `bun-ant-audio-in` / `bun-ant-audio-out` and the `snd_pcm_*` entry points. And the embedded `audio-capture.node`, a Node-API addon, has a `NEEDED` entry for `libasound.so.2` and no `DT_RUNPATH` or `DT_RPATH` of its own. That is presumably why the package uses the variable: a `DT_RUNPATH` on the executable is searched only for the executable's own lookups, not the addon's. A `DT_RPATH` is searched for both, because glibc also consults the executable's `DT_RPATH` for objects that have no `DT_RUNPATH`, and unlike the variable it does not reach child processes. I could not test that against voice input, so it is a direction rather than a verified fix.

Workaround: put `env -u LD_LIBRARY_PATH` in front of the affected command.

Observed on aarch64-linux with master at 46e38030bc10987fc14dab098d622555198accd2 and 6f238ede3d62310c557ac64df4876ea595823cfc (both claude-code 2.1.316, glibc 2.44, alsa-lib 1.2.16.1), and nixos-26.05 at fd1462031fdee08f65fd0b4c6b64e22239a77870. Not checked on x86_64-linux.

🤖 An AI agent assisted with this work; frst-factbird remains accountable for it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583171
