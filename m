From: "Stormageddon37" <Stormageddon37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pocketbard: init at 3.2.0-240
Date: Mon, 16 Nov 2026 15:32:32 +0000
Message-ID: <589063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589063
X-GitHub-Login: Stormageddon37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added support for a new package for an app called [Pocket Bard](https://pocketbard.app) which is a proprietary app for background music for DnD and other tabletop RPGs
- Uses their upstream `.deb` and unpacked with `dpkg`
- `libwwisebridge.so` (their bundled audio backend) uses `dlopen()` with its PulseAudio backend by bare soname with no `DT_NEEDED`/RPATH, so `autoPatchelfHook` can't fix it up; without `libpulse.so.0` reachable it segfaults on startup. Added `libpulseaudio` and wrapped the binary with `makeWrapper` to put it on `LD_LIBRARY_PATH`.
- Tested interactively on NixOS (KDE Plasma, Wayland): launches, renders with no errors, completes its full startup flow (auth, catalog fetch, remote config).
- Maintainer entry added in a separate commit

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589063
base-commit: cbff80e12d89c1ed5cc84d9af744c0fdab68ba54
