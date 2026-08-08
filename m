From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.6.0
Date: Sat, 08 Aug 2026 18:47:25 +0000
Message-ID: <550556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550556
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fastmail unpublished the 1.4.0 release, so the previous download URLs now return 404 and the package could no longer be built. The update script was run against the current latest metadata, which points to 1.5.1 for all three platforms, and the new hashes were verified against the published latest-linux.yml, latest-linux-arm64.yml, and latest-mac.yml manifests.

The 1.5.1 AppImages no longer bundle the musl variants of sharp, so the preFixup hook that removed them is no longer needed.

The bundled sharp libraries can also no longer be rewritten with patchelf, which means autoPatchelfHook must be removed. Its _init routine lives at file offset 0x25c in libvips-cpp, inside the region patchelf overwrites when it relocates the string table, and the rewritten library segfaults when electron loads it.

Dropping the hook on its own would leave sharp unable to load at all. The libraries find each other through $ORIGIN-relative runpaths and pick up libgcc_s and glibc from electron, but nothing supplies libstdc++: electron does not link it, and while electron's own libstdc++ directory appears in its DT_RUNPATH, the loader does not consult a RUNPATH when resolving the dependencies of a dlopen'd object. Loading sharp therefore failed with "ERR_DLOPEN_FAILED: libstdc++.so.6: cannot open shared object file". The failure was quiet, because the app's sharp-shim.js catches it and carries on with image processing disabled, but it also reported the error to Fastmail's Sentry on every launch.

Passing the libstdc++ directory through LD_LIBRARY_PATH in the wrapper resolves the dependency without touching the libraries, so sharp loads and libvips-cpp stays intact.

## Notes

I haven't built on aarch64-linux. The hash is verified against upstream's _latest-linux-arm64.yml_, but I haven't been able to build it to verify.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550556
base-commit: ac6b2166e7a9375683b8e98f860f273222337b16
