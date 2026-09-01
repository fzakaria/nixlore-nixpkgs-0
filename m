From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] davinci-resolve: fix blackmagicraw-player/speedtest Qt ABI mismatch
Date: Tue, 01 Sep 2026 20:16:07 +0000
Message-ID: <558907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558907
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`blackmagicraw-player` and `blackmagicraw-speedtest` crash on startup (segfault in `QGraphicsView`/`QFileDialog`) when opened from the file picker or with a file argument.

The BRAW tools bundle their own Qt (5.9) under `BlackmagicRAWPlayer/lib` and `...`/plugins`. The shared `davinci-wrapper` (used by every extra-program wrapper) re-enters the FHS environment but leaves `LD_LIBRARY_PATH`/`QT_PLUGIN_PATH` pointed at Resolve's Qt (5.15), so the BRAW binaries load a mismatched Qt ABI and crash.

## Modifications

Add a dedicated `mkBrawWrapper` that, for the two BRAW tools only, exports the app's own `lib` and `plugins` directories into `LD_LIBRARY_PATH`/`QT_PLUGIN_PATH` before `exec`-ing. The other wrappers (control panels, fairlight, remote monitor) keep the existing shared wrapper unchanged.

## Result

Both `blackmagicraw-player` and `blackmagicraw-speedtest` launch and open files without the segfault. Verified on NixOS 26.05 with DaVinci Resolve Studio 21.0.x.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [ ] Tested the existing tests
- [ ] Added tests (if needed)
- [ ] Added documentation (if needed)
- [x] Your commit message contains a [skip ci link](https://nixpkgs.org/documentation/contributing/build-infrastructure/#running-or-skipping-ci) if you don't want to run the CI

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558907
base-commit: 1aad18844df358bd37d7a0ade753ee74ab26b1ae
