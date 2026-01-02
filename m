From: "ffflick-gh" <ffflick-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/actual: ERR_DLOPEN_FAILED when creating databse with better-sqlite3
Date: Fri, 02 Jan 2026 20:49:50 +0000
Message-ID: <476366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476366
X-GitHub-Login: ffflick-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After enabling `services.actual`, my config builds successfully but the systemd service fails to start. It seems the issue is with one of the dependencies (`better-sqlite3`) failing to load a shared library. See log output below.

### Steps to reproduce

Add the following to your nixos configuration:
```
services.actual = {
  enable = true;
};
```

### Expected behaviour

The systemd service for actual should start successfully.

### Screenshots

_No response_

### Relevant log output

```console
actual-server[1441]: Using default data directory. You can specify a custom config with --config
actual-server[1441]: Data directory: /var/lib/private/actual
actual-server[1441]: Checking if there are any migrations to run for direction "up"...
actual-server[1441]: node:internal/modules/cjs/loader:1865
actual-server[1441]:   return process.dlopen(module, path.toNamespacedPath(filename));
actual-server[1441]:                  ^
actual-server[1441]: Error: /nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v86String9Utf8ValueC1EPNS_7IsolateENS_5LocalINS_5ValueEEENS0_12WriteOptionsE
actual-server[1441]:     at Object..node (node:internal/modules/cjs/loader:1865:18)
actual-server[1441]:     at Module.load (node:internal/modules/cjs/loader:1441:32)
actual-server[1441]:     at Function._load (node:internal/modules/cjs/loader:1263:12)
actual-server[1441]:     at TracingChannel.traceSync (node:diagnostics_channel:328:14)
actual-server[1441]:     at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
actual-server[1441]:     at Module.require (node:internal/modules/cjs/loader:1463:12)
actual-server[1441]:     at require (node:internal/modules/helpers:147:16)
actual-server[1441]:     at bindings (/nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/bindings/bindings.js:112:48)
actual-server[1441]:     at new Database (/nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/better-sqlite3/lib/database.js:48:64)
actual-server[1441]:     at openDatabase (file:///nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/packages/sync-server/src/db.js:49:32) {
actual-server[1441]:   code: 'ERR_DLOPEN_FAILED'
actual-server[1441]: }
actual-server[1441]: Node.js v22.21.1
systemd[1]: actual.service: Main process exited, code=exited, status=1/FAILURE
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers


@PatrickDaG 
@oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476366
