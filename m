From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] ffmpeg: sign Darwin binaries
Date: Mon, 04 May 2026 09:22:54 +0000
Message-ID: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `autoSignDarwinBinariesHook` to ffmpeg native build inputs on Darwin.
- Fix invalid Mach-O signatures left after fixup, which caused macOS to kill ffmpeg at exec time.
- Keep the change scoped to Darwin; Linux evaluation does not include the hook.

## Testing
- Built `.#ffmpeg-headless` on aarch64-darwin.
- Verified `ffmpeg -version` runs.
- Verified `codesign --verify --verbose=4` passes for the ffmpeg binary and `libavcodec.62.dylib`.
- Verified a minimal sandboxed ffmpeg mandelbrot derivation passes.
- Verified `nix build .#kvazaar --no-link -L` passes with 13/13 tests.
- Skipped `nixpkgs-review` here because maintainer is running it now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516396
base-commit: 78210370493566ed41cb0ef1c8ab150367214911
