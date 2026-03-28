From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_super-productivity_17.2.1_=E2=86=92_18.0.0?=
Date: Sat, 28 Mar 2026 12:52:42 +0000
Message-ID: <504366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504366
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

super-productivity

### Upstream version

18.0.0

### Nixpkgs version

17.2.1

### Changelog

https://github.com/super-productivity/super-productivity/releases/tag/v18.0.0

### Additional context

Updating the version and hashes alone is not enough to update this package it seems, as it can't manage caching for some NPM dependencies, here is the logs of the evaluation (I did it on my machine by manually copying the derivation and changing the version and hashes)

```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nmn3zvg8nd4x0hp5kfrisx26kc2c3402-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/2vz6nw8fwhywiy9k5cdampzajqaw1gzg-super-productivity-deps-18.0.0/package-lock.json
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm warn ERESOLVE overriding peer dependency
npm warn While resolving: @angular/build@21.2.3
npm warn Found: vitest@undefined
npm warn node_modules/@angular-devkit/build-angular/node_modules/vitest
npm warn
npm warn Could not resolve dependency:
npm warn peerOptional vitest@"^4.0.8" from @angular/build@21.2.3
npm warn node_modules/@angular-devkit/build-angular/node_modules/@angular/build
npm warn   @angular/build@"21.2.3" from @angular-devkit/build-angular@21.2.3
npm warn   node_modules/@angular-devkit/build-angular
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/minimatch failed: cache mode is 'only-if-cached' but no cached response is available.
npm error A complete log of this run can be found in: /build/cache/_logs/2026-03-28T02_05_48_636Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

### Notify maintainers

@pineapplehunter @tebriel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504366
