From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renovate
Date: Wed, 03 Sep 2025 11:07:58 +0000
Message-ID: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

nix build nixpkgs/nixos-25.05#renovate

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.renovate.x86_64-linux

### Relevant log output

```console
Running phase: buildPhase

> renovate@39.264.0 build /build/source
> run-s clean 'generate:*' 'compile:*' create-json-schema


> renovate@39.264.0 clean /build/source
> rimraf dist tmp


> renovate@39.264.0 generate:imports /build/source
> node tools/generate-imports.mjs

generating imports
> data/debian-distro-info.json
> data/kubernetes-api.json5
> data/node-js-schedule.json
> data/ubuntu-distro-info.json
> node_modules/emojibase-data/en/shortcodes/github.json
generating hashes

> renovate@39.264.0 compile:ts /build/source
> tsc -p tsconfig.app.json


> renovate@39.264.0 create-json-schema /build/source
> tsx tools/generate-schema.ts && prettier --write --cache 'renovate-schema.json'

/build/source/lib/modules/manager/bazel-module/extract.ts:1
import { dirname } from 'upath';
         ^

SyntaxError: The requested module 'upath' does not provide an export named 'dirname'
    at ModuleJob._instantiate (node:internal/modules/esm/module_job:228:21)
    at async ModuleJob.run (node:internal/modules/esm/module_job:335:5)
    at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:647:26)
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:117:5)

Node.js v22.18.0
 ELIFECYCLE  Command failed with exit code 1.
ERROR: "create-json-schema" exited with 1.
 ELIFECYCLE  Command failed with exit code 1.
```

### Additional context

I suspect https://github.com/NixOS/nixpkgs/pull/436694

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.20250826.4e7667a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/maralorn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/maralorn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/maralorn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/maralorn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/y4bqsq5qzmhif30yy3vxhrbvfnq2x164-lix-2.91.3/share`
 - nixpkgs: `/nix/store/7swmjsxz9m2gamk8q5m0m2byb2gq35v5-source`

### Notify maintainers

@nycodeghg @natsukium

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439811
