From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: add libpulseaudio to runtimeDependencies
Date: Sun, 11 Oct 2026 04:33:51 +0000
Message-ID: <572687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572687
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #540782

Accessibility signal sounds (formerly audio cues) are silent in `vscode` and `vscodium`. These sounds give screen reader users feedback on errors, warnings, breakpoints and other editor events, so this is an accessibility problem, not a cosmetic one. I am a blind user and rely on them daily.

## Cause

The Electron binary loads `libpulse.so.0` with `dlopen()`. The library is neither in `DT_NEEDED` nor reachable through the RUNPATH, so the load fails silently and Chromium falls back to ALSA. On my system (PipeWire with `services.pipewire.alsa.enable = false`) the ALSA default device is not routed to the sound server and nothing is played. I have not checked whether setups with ALSA routing enabled are affected.

## Fix

Add `libpulseaudio` to `runtimeDependencies` in the shared `buildVscode` expression, so `autoPatchelfHook` puts it in the RUNPATH. No wrapper or `LD_LIBRARY_PATH` change. The binary `electron` package already has `libpulseaudio` in its rpath for the same reason.

Linux only. This also applies to the other `buildVscode` users (`code-cursor`, `kiro`, `antigravity-ide`, `devin-desktop`).

## Testing

- Daily use: I have been running VSCodium on my NixOS 26.05 workstation with `libpulseaudio` made available through a local overlay since July 2026, with Orca, without any side effect. That overlay first used `LD_LIBRARY_PATH`; it now carries exactly the change of this PR (`runtimeDependencies`), and the signal sounds work ("Help: List Signal Sounds").
- Built `vscodium` and `vscode` on x86_64-linux from this branch; `readelf -d` shows `libpulseaudio` in the RUNPATH of both binaries.
- Not tested: sound playback with the binaries built from master, the other `buildVscode` users, and aarch64-linux.

## AI disclosure

Claude Code (Claude Opus 5.5) helped diagnose the missing RUNPATH entry and draft the change and this description. I reviewed the change and tested it myself on my own machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572687
base-commit: e09469036b40d0adf53de461404a33d034f6a61e
