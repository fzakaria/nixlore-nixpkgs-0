From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: invalid signature on aarch64-darwin
Date: Sat, 25 Apr 2026 12:19:35 +0000
Message-ID: <511265.c4319594516@nixpkgs.nixlore.dev>
In-Reply-To: <511265@nixpkgs.nixlore.dev>
References: <511265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511265#issuecomment-4319594516
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this also affects `ffmpeg-headless` on `aarch64-darwin` (nixpkgs-unstable `01fbdeef`, nix 2.34.6, macOS 26.4.1 / 25E253).

**Downstream breakage:** `python3.12-av-16.1.0` (PyAV) → `faster-whisper` → `hermes-agent`. The `pythonImportsCheckPhase` SIGKILLs when importing `av._core`, which dlopens the broken ffmpeg-headless dylibs.

**Additional data points:**

- All 7 dylibs in `ffmpeg-headless-8.0.1-lib` have invalid signatures; `ffmpeg-8.0.1-lib` (non-headless, same nixpkgs rev) is fine — consistent with the nondeterministic trigger (sibling output already in store at build start).
- `nix build --rebuild` of the same derivation also produces invalid signatures, ruling out store corruption.
- macOS crash report confirms: `EXC_BAD_ACCESS / SIGKILL (Code Signature Invalid)`, termination namespace `CODESIGNING`, indicator `Invalid Page`, faulting in `__TEXT` of `libavdevice.62.1.100.dylib`.

**Root cause** is the nix daemon's `RewritingSink` in `derivation-builder.cc` rewriting scratch-path bytes post-build without updating Mach-O page hashes. Fix in progress: [NixOS/nix#15638](https://github.com/NixOS/nix/pull/15638).
