From: "rattboi" <rattboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] noiz2sa: init at 0.52
Date: Mon, 01 Jun 2026 06:15:44 +0000
Message-ID: <526632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632
X-GitHub-Login: rattboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `noiz2sa`, an abstract shoot-em-up originally by ABA Games (2003), using the SDL2 port by IoriBranford. The original game used 640x480x8bpp rendering which is poorly supported on modern hardware; this port runs in desktop resolution with 32-bit color via SDL2/OpenGL.

## Checklist

- [x] package built on my machine
- [x] `meta.description` is set
- [x] `meta.license` is set
- [x] `meta.maintainers` is set
- [x] `meta.platforms` is set
- [x] `meta.mainProgram` is set
- [ ] NixOS module (not applicable)

## Testing

Built and ran on NixOS (x86_64-linux):

    nix-build -A noiz2sa

Game launches, audio works, controls work, high scores persist to `~/.local/share/noiz2sa/`.

## Notes

- Binary assets (sounds, images) are committed directly to the source repo to avoid Git LFS, which nixpkgs fetchers don't support
- OGG music files were re-encoded with libvorbis floor type 1 for compatibility with stb_vorbis (the backend used by SDL2_mixer ≥ 2.6)
- Links against the existing nixpkgs `bulletml` package, same as `rrootage`, `titanion`, and other ABA Games ports

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526632
base-commit: 411f6109cea3c4f4f6b46bf04d9fe2d8abba8f64
