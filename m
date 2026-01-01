From: "MorganTL" <MorganTL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: actual-server 25.12.0: service fails to start
Date: Thu, 01 Jan 2026 13:25:20 +0000
Message-ID: <475898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475898
X-GitHub-Login: MorganTL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using actual-server 25.12.0, the service fails to start due to an `undefined symbol` error. To workaround the error, I tried using actual-server 25.11.0 from nixpkg-stable (25.11) and the service starts without error.

### Steps to reproduce

My actual-server config:
```nix
services.actual = {
    enable = true;
    settings = {
       port = 8081;
       hostname = "127.0.0.1";
    };
};
```

### Expected behaviour

The service starts without error

### Screenshots

_No response_

### Relevant log output

```console
> journalctl -u actual.service
Jan 01 21:18:48 poi systemd[1]: Starting Actual server, a local-first personal finance app...
Jan 01 21:18:49 poi systemd[1]: Started Actual server, a local-first personal finance app.
Jan 01 21:18:49 poi actual-server[36341]: Using default data directory. You can specify a custom config with --config
Jan 01 21:18:49 poi actual-server[36341]: Data directory: /var/lib/private/actual
Jan 01 21:18:49 poi actual-server[36341]: Checking if there are any migrations to run for direction "up"...
Jan 01 21:18:49 poi actual-server[36341]: Migrations: DONE
Jan 01 21:18:50 poi actual-server[36341]: node:internal/modules/cjs/loader:1865
Jan 01 21:18:50 poi actual-server[36341]:   return process.dlopen(module, path.toNamespacedPath(filename));
Jan 01 21:18:50 poi actual-server[36341]:                  ^
Jan 01 21:18:50 poi actual-server[36341]: Error: /nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/better-sqlite3/build/Release/better_sqlite3.node: undefined symbol: _ZN2v86String9Utf8ValueC1EPNS_7IsolateENS_5LocalINS_5ValueEEENS0_12WriteOptionsE
Jan 01 21:18:50 poi actual-server[36341]:     at Object..node (node:internal/modules/cjs/loader:1865:18)
Jan 01 21:18:50 poi actual-server[36341]:     at Module.load (node:internal/modules/cjs/loader:1441:32)
Jan 01 21:18:50 poi actual-server[36341]:     at Function._load (node:internal/modules/cjs/loader:1263:12)
Jan 01 21:18:50 poi actual-server[36341]:     at TracingChannel.traceSync (node:diagnostics_channel:328:14)
Jan 01 21:18:50 poi actual-server[36341]:     at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
Jan 01 21:18:50 poi actual-server[36341]:     at Module.require (node:internal/modules/cjs/loader:1463:12)
Jan 01 21:18:50 poi actual-server[36341]:     at require (node:internal/modules/helpers:147:16)
Jan 01 21:18:50 poi actual-server[36341]:     at bindings (/nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/bindings/bindings.js:112:48)
Jan 01 21:18:50 poi actual-server[36341]:     at new Database (/nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/node_modules/better-sqlite3/lib/database.js:48:64)
Jan 01 21:18:50 poi actual-server[36341]:     at openDatabase (file:///nix/store/l632q16pynl84bqqjsmf4mmrp03hhscg-actual-server-25.12.0/lib/actual/packages/sync-server/src/db.js:49:32) {
Jan 01 21:18:50 poi actual-server[36341]:   code: 'ERR_DLOPEN_FAILED'
Jan 01 21:18:50 poi actual-server[36341]: }
Jan 01 21:18:50 poi actual-server[36341]: Node.js v22.21.1
Jan 01 21:18:50 poi systemd[1]: actual.service: Main process exited, code=exited, status=1/FAILURE
Jan 01 21:18:50 poi systemd[1]: actual.service: Failed with result 'exit-code'.
Jan 01 21:18:50 poi systemd[1]: actual.service: Consumed 1.298s CPU time, 146.1M memory peak, 924K read from disk.
Jan 01 21:18:50 poi systemd[1]: actual.service: Scheduled restart job, restart counter is at 1.
at 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`


### Notify maintainers

@oddlama @PatrickDaG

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475898
