From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mongosh
Date: Thu, 01 Jan 2026 12:28:02 +0000
Message-ID: <475881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475881
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Trying to build version 2.5.10 on aarch64-darwin fails.
See e.g. https://hydra.nixos.org/build/318061361

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318061361

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/nl4jf2n89g191zqcd576r2jfi19nmnj2-source
source root is source
Running phase: patchPhase
applying patch /nix/store/8xg5jzbc83kpn3xalqdjkfxjks2ildnb-disable-telemetry.patch
patching file packages/cli-repl/src/cli-repl.ts
Hunk #1 succeeded at 158 (offset -1 lines).
Executing npmConfigHook
Configuring npm
Validating consistency between /nix/var/nix/builds/nix-31220-2523212387/source/package-lock.json and /nix/store/7ah5sq03g1yfdcwi9acphdqhv5pykrqq-mongosh-2.5.10-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/7ah5sq03g1yfdcwi9acphdqhv5pykrqq-mongosh-2.5.10-npm-deps
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/js-yaml failed: cache mode is 'only-if-cached' but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/7ah5sq03g1yfdcwi9acphdqhv5pykrqq-mongosh-2.5.10-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin
copying path '/nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/louis/.config/nix/nix.conf:/Users/louis/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8ajaw318zmd79ckks0556vk77s35d9jh-lix-2.93.3/share`
 - channels(root): `""`
 - channels(louis): `"home-manager"`
 - nixpkgs: `/nix/store/zqb72762xgvx9vq5a7sr9xjfl0w9zr25-source`

### Notify maintainers

@aaronjheng 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475881
