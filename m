From: "Larswa" <Larswa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] whisper-dictate: init at 0.2.23
Date: Sun, 17 May 2026 11:45:18 +0000
Message-ID: <521229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521229
X-GitHub-Login: Larswa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [whisper-dictate](https://github.com/FactusConsulting/whisper-dictate) v0.2.23 — an app-agnostic, push-to-talk voice dictation tool that runs Whisper STT fully locally.

Hold a configurable key, speak, release — the transcribed text is injected into whatever window has focus via `pynput`/`evdev`. Nothing is sent off-device.

## Package details

| Field | Value |
|---|---|
| pname | `whisper-dictate` |
| version | `0.2.23` |
| license | MIT |
| platforms | `lib.platforms.unix` |
| mainProgram | `whisper-dictate` |

The package is a single Python script (`voice_pi.py`) wrapped with `makeWrapper` around a `python3.withPackages` environment. Linux-specific extras (`evdev`, `scipy`) are included via `lib.optionals stdenv.isLinux`.

## Checklist

- [x] `package.nix` placed at `pkgs/by-name/wh/whisper-dictate/package.nix`
- [x] `fetchFromGitHub` with tagged release
- [x] `meta` block: `description`, `longDescription`, `homepage`, `changelog`, `license`, `platforms`, `mainProgram`
- [x] Uses `makeWrapper` + `python3.withPackages` pattern
- [x] Platform-conditional dependencies via `lib.optionals stdenv.isLinux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521229
base-commit: 6eaff3be6883e001f646008969f6a151b81c8aa6
