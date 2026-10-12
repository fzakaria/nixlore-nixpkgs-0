From: "1H0" <1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/audiobookshelf: support absolute dataDir
Date: Mon, 12 Oct 2026 21:23:02 +0000
Message-ID: <573381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573381
X-GitHub-Login: 1H0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `dataDir` option of Audiobookshelf only supports paths relative to `/var/lib`. This was already reported some time ago in https://github.com/NixOS/nixpkgs/issues/438663.

This PR adds support for setting absolute paths for `dataDir` while preserving the ability to set relative paths.

When working on this, I was also thinking about preparing for a future deprecation of relative paths for `dataDir` by emitting a warning:

```nix
warnings = mkIf (!hasPrefix "/" cfg.dataDir) [
 ''
   services.audiobookshelf.dataDir = "${cfg.dataDir}" is a relative path,
   which resolves to "${dataDirAbs}".

   This behavior is deprecated. Please use an absolute path instead
   (e.g. "/var/lib/audiobookshelf").

   Support for relative paths will be removed in a future release.
 ''
];
```

This would allow us to set the type of `dataDir` to `types.path` in a future release. This would mean people currently setting a relative path would have to alter their config, but also use a type better suited for this config option. Let me know your opinion on that!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573381
base-commit: 8d6dac12c72263373828586e1a34940d1f0267ca
