From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: Build fails on aarch64-linux
Date: Tue, 25 Nov 2025 19:18:59 +0000
Message-ID: <465029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465029
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05) (master branch)

### Describe the bug

Firefox cannot find the `@esbuild/linux-arm64` npm package during build

### Steps to reproduce

Build Firefox for aarch64-linux 

### Expected behaviour

It should build

### Screenshots

_No response_

### Relevant log output

```console
npm error code 1
npm error path /build/firefox/node_modules/esbuild
npm error command failed
npm error command sh -c node install.js
npm error [esbuild] Failed to find package "@esbuild/linux-arm64" on the file system
npm error
npm error This can happen if you use the "--no-optional" flag. The "optionalDependencies"
npm error package.json feature is used by esbuild to install the correct binary executable
npm error for your current platform. This install script will now attempt to work around
npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
npm error
npm error [esbuild] Trying to install package "@esbuild/linux-arm64" using npm
npm error [esbuild] Failed to install package "@esbuild/linux-arm64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/li>
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/@esbuild%2flinux-arm64 failed: cache mode is 'only-if-cached' but no cached response is available.
npm error npm error A complete log of this run can be found in: /build/.npm/_logs/2025-11-25T19_13_00_158Z-debug-0.log
npm error
npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.9.tgz"
npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/linux-arm64/-/linux-arm64-0.25.9.tgz": getaddrinfo EAI_AGAIN registry.npmjs.org
npm error /build/firefox/node_modules/esbuild/install.js:277
npm error         throw new Error(`Failed to install package "${pkg}"`);
npm error               ^
npm error
npm error Error: Failed to install package "@esbuild/linux-arm64"
npm error     at checkAndPreparePackage (/build/firefox/node_modules/esbuild/install.js:277:15)
npm error     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
npm error
npm error Node.js v22.20.0
npm error A complete log of this run can be found in: /build/.npm/_logs/2025-11-25T19_12_59_976Z-debug-0.log
```

### Additional context

I'm using nixos-apple-silicon

### System metadata

(it says 25.11 because I'm trying to update to 26.05 right now but can't because of this error)
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251107.26eb904`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6klybn9wl3vxrwah5z04vx0bzs0rj90s-source`
```

### Notify maintainers

@lovesegfault @mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465029
