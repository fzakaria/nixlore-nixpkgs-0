From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update geph and switch to update.sh
Date: Sun, 19 Apr 2026 09:37:18 +0000
Message-ID: <511331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511331
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to issues with the [update bot](https://nixpkgs-update-logs.nix-community.org/geph/2026-04-13.log), I’ve replaced the tag matching method with a custom script.
Of course, this is a bit of a hack, and I’d still prefer to use the previous configuration.
```
--- SHOWING ERROR LOG FOR geph5-0.2.93 ----------------------

Traceback (most recent call last):
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/__init__.py", line 467, in main
    package = update(options)
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py", line 209, in update
    update_hash = update_version(
        opts,
    ...<3 lines>...
        opts.version_regex,
    )
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py", line 113, in update_version
    new_version = fetch_new_version(opts, package, version, preference, version_regex)
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py", line 103, in fetch_new_version
    return fetch_latest_version(package.parsed_url, config)
  File "/nix/store/wcgd7rkrfilbwdd7nm67d345bqmjxjfw-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/version/__init__.py", line 196, in fetch_latest_version
    raise VersionError(
    ...<2 lines>...
    )
nix_update.errors.VersionError: No version matched the regex. The following versions were found:
sillad-v0.2.7
sillad-sosistab3-v0.2.17
sillad-native-tls-v0.2.12
sillad-meeklike-v0.1.2
sillad-hex-v0.1.1
sillad-conntest-v0.2.1
picomux-v0.1.15
nanorpc-sillad-v0.1.3
mizaru2-v0.2.16
geph5-misc-rpc-v0.2.90


--- SHOWING ERROR LOG FOR geph5-0.2.93 ----------------------
The update script for geph5-0.2.93 failed with exit code 1
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511331
base-commit: 50a1884f167b2bb42adb349e7049e38c58cdd285
