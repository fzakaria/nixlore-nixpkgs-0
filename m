From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] frame-media-converter: init at 0.30.0
Date: Sat, 11 Jul 2026 16:44:40 +0000
Message-ID: <540801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540801
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add Frame 0.30.0 as frame-media-converter; pkgs.frame is already occupied.
- Build the frame-app workspace package from source and install the desktop entry plus five hicolor icons.
- Wrap only frame with nixpkgs FFmpeg, system-media-tools mode, and the Nix-managed update explanation.

## Validation

Base commit: 58ac14d00e963f59c5a3f301d3c276341fb0884b

- Linux Docker build with Nix sandbox enabled passed. The container is aarch64-linux and uses NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM only for validation; package metadata remains x86_64-linux.
- Default check phase passed: 634 tests passed, 0 failed, 6 upstream-ignored.
- Maintainer validation passed.
- nixfmt check passed.
- nixpkgs-review rev passed and built frame-media-converter.
- nixpkgs-vet passed against the upstream master base.
- Output verification found the binary, desktop entry, five icons, no bundled resources/binaries, wrapper FFmpeg path and both environment variables, and no missing ELF dependency in ldd. Recursive closure: 1.1 GiB.

## Remaining before ready

Manual smoke tests are not run: this environment has no native x86_64 Linux desktop, X11, or Wayland session. The draft needs independent x86_64 Linux X11 and Wayland smoke tests covering launch and icon, ffprobe analysis, H.264 preview, MP4 to WebM and WAV to MP3 conversion, and the Check now Nix-managed update message.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540801
base-commit: 4275338cc3dd1630dd0dd29a60d31e036f4ef29e
