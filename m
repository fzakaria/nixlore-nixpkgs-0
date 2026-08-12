From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jellyfin-plugin-dlna: init at 11.0.0.0
Date: Wed, 12 Aug 2026 16:41:10 +0000
Message-ID: <551937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551937
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages the DLNA plugin, which was part of the Jellyfin server until 10.9 and
now lives in its own repository. Part of #551935.

The output layout is `lib/jellyfin/plugins/DLNA_11.0.0.0/`, holding the four
assemblies listed in upstream's `build.yaml` plus a `meta.json` manifest, so
that a consumer only has to place the directory where Jellyfin looks for it.
`services.jellyfin.plugins` in #551938 does exactly that.

Two things that are not obvious:

- `src/Directory.Build.Props` hardcodes `0.0.0.0`; upstream's CI passes the real
  version on the command line, hence `-p:Version=`. Without it Jellyfin sees
  every rebuild as the same plugin version.
- `targetAbi` in the manifest tracks upstream's `build.yaml`, not the `jellyfin`
  package. Jellyfin skips a plugin whose `targetAbi` is newer than the running
  server, so pinning it to our `jellyfin` version would break the plugin on
  anyone running an older server.

Loading is covered by the NixOS test in #551938, which asserts on
`Loaded plugin: DLNA 11.0.0.0` in the journal rather than on the files being
present — Jellyfin skips a plugin it cannot use without failing to start, so the
log is the only thing that distinguishes loaded from silently ignored.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551937
base-commit: 7b9111ef032ca9b68dab2fc005802fd426ef438f
