From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exegol: relax requests deps
Date: Sat, 25 Apr 2026 10:11:01 +0000
Message-ID: <513327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513327
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Fixes the build of `exegol` by relaxing its `requests` dependency constraint.

The package was failing during `pythonRuntimeDepsCheckHook` because upstream requires `requests~=2.32.5`, while nixpkgs currently provides `requests` 2.33.1:

```text
requests~=2.32.5 not satisfied by version 2.33.1
````

Relaxing the dependency allows `exegol` to build against the `requests` version available in nixpkgs.

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [ ] aarch64-linux
  * [ ] x86_64-darwin
  * [ ] aarch64-darwin
* Tested, as applicable:

  * [ ] [NixOS tests] in [nixos/tests].
  * [ ] [Package tests] at `passthru.tests`.
  * [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
* [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
* [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
* Nixpkgs Release Notes

  * [ ] Package update: when the change is major or breaking.
* NixOS Release Notes

  * [ ] Module addition: when adding a new NixOS module.
  * [ ] Module update: when the change is significant.
* [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513327
base-commit: ca494ae9d014d9a54b44bfb0b1d13d0cc2b97b84
