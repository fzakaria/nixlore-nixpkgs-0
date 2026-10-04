From: "manfredmacx" <manfredmacx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] readability-js-server: init at 2.0.1
Date: Sun, 04 Oct 2026 11:14:17 +0000
Message-ID: <570126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570126
X-GitHub-Login: manfredmacx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [readability-js-server](https://github.com/phpdocker-io/readability-js-server), Mozilla's Readability.js (the same engine behind Firefox's Reader View) wrapped as a small Express HTTP service.

- nixpkgs already has two Readability-based packages, `readability-cli` and `readability-extractor`, but both are oneshot CLI tools for one-off extraction. Neither covers running Readability as a long-lived HTTP service you POST a URL to and get back parsed article content, which is what this upstream project provides and what several self-hosted RSS readers' "full content" extensions expect to talk to.
- Plain npm package, no native addons, so `buildNpmPackage` + `dontNpmBuild` is enough - nothing to actually compile.
- The upstream repo's root `Makefile` is there for its Helm chart (`charts/`), and its default target chains into `helm-verify`, which needs a `helm` binary not present in the build sandbox. Since there's nothing to build, `buildPhase` is overridden to a no-op and `doCheck` is disabled to avoid invoking it.

Using this to replace a plain OCI container running the same upstream image (`phpdockerio/readability-js-server`) in my own homelab, fronting a FreshRSS instance's xExtension-Readable extension. Verified running (built and tested against this branch's `nixpkgs` - server starts, listens on `$PORT`, and correctly fetches + parses a real page) and in production on nixos-26.05.

This description, and the packaging work described above, were drafted with assistance from Claude Code (claude-sonnet-5); I reviewed and take responsibility for the contribution per the [automation/AI policy]. The commit carries the corresponding `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570126
base-commit: 859f96b823f7f3d861a322fbbbd885cba056f73f
