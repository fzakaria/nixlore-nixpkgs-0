From: "Freezex121" <Freezex121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voiceio: init at 1.18.3
Date: Fri, 13 Nov 2026 13:41:19 +0000
Message-ID: <587684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587684
X-GitHub-Login: Freezex121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [voiceio](https://voiceio.dev/), offline voice dictation for Linux (MIT).

## What it is

`voiceio` transcribes speech locally (faster-whisper / Parakeet via onnxruntime) and types the result at the cursor on Wayland and X11. It is a Python application (`python-voiceio` on PyPI); the desktop pieces (microphone, global hotkeys, tray) sit behind a `desktop` extra upstream, and this derivation ships them.

## Packaging notes

- Every runtime dependency is already in nixpkgs: `faster-whisper`, `ctranslate2`, `onnxruntime`, `wordfreq`, `sounddevice`, `evdev`, `pynput`, `pystray`, `pillow`.
- The IBus engine and the AppIndicator tray run under an interpreter that has PyGObject; upstream resolves it through `VOICEIO_SYSTEM_PYTHON`, so the wrapper sets that to `python3.withPackages (... pygobject3)` rather than wrapping a second environment.
- `dontWrapGApps = true` and the GApps args are folded into the single Python wrapper (same pattern as many GTK applications here), so `voiceio` and `voiceio-toggle` get one wrapper each.
- `doCheck = false`: the test suite downloads speech models. It is not a skipped smoke test; `pythonImportsCheck` covers the import path.
- Based on the derivation upstream ships in `nix/package.nix` (with the author's note that it was written without a Nix toolchain), adapted to nixpkgs conventions.

## Testing

Built against master (`c978fc44f77f`) in a `nixos/nix` container:

```
$ nix-build -A voiceio --no-out-link
/nix/store/...-python-voiceio-1.18.3
$ $out/bin/voiceio --help
usage: voiceio [-h] [-V] COMMAND ...
```

`pythonImportsCheck` (`voiceio`, `voiceio.core.engine`) passes. Not exercised: microphone capture, hotkeys and text injection, which need a running desktop session.

## Disclosure

I am not the upstream author. I submitted this as part of a packaging bounty the upstream author posted (paid on merge), and the package contains no upstream changes. No maintainer entry is added, since I am not the person who should be maintaining it; @Hugo0 may want to be listed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587684
base-commit: 9298df729fb17547fe63571fd03edc041c0c7fea
