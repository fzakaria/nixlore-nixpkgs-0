From: "nikore" <nikore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zx
Date: Mon, 05 Jan 2026 19:16:27 +0000
Message-ID: <477245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477245
X-GitHub-Login: nikore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- update to the latest version
- try to rebuild my system which depends on `zx` 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
follows 'nixpkgs'
error: Cannot build '/nix/store/w8lmcknl6k1db725p8niyv672jjpdpc4-zx-8.8.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/r7cwc863pzxyj3p5iwnj5j2dfx1wsb5v-zx-8.8.5
       Last 25 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/f3cfy2bj2sngxzdljwq9v9p6pdz2z6f4-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/a4rd5ry7i1v9v2abkd2yr8njnj0rps72-zx-8.8.5-npm-deps/package-lock.json
       > Making cache writable
       > Setting npm_config_cache to /build/cache
       > Installing dependencies
       > npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
       > npm warn Unknown env config "platform". This will stop working in the next major version of npm.
       > npm warn Unknown env config "arch". This will stop working in the next major version of npm.
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/esbuild failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error A complete log of this run can be found in: /build/cache/_logs/2026-01-05T18_55_36_435Z-debug-0.log
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         nix log /nix/store/w8lmcknl6k1db725p8niyv672jjpdpc4-zx-8.8.5.drv
```

### Additional context

It looks like the package is manually setting a version of esbuild (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/zx/zx/package.nix#L19) than what package.json is calling for (https://github.com/google/zx/blob/main/package.json#L128) 

### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`
```

### Notify maintainers

@jlbribeiro 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477245
