From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: fails to start because of vectorchord version mismatch
Date: Sun, 15 Mar 2026 09:40:14 +0000
Message-ID: <500029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500029
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Building immich and postgress with latest available packages makes the immich service not start outputs error about VectorChord version mismatch.

### Steps to reproduce

- pull latest nixpkgs-nightly
- enable immich
- check does it start

### Expected behaviour

Immich starts with no issues regarding VectorChord mismatch

### Screenshots

_No response_

### Relevant log output

```console
Mar 15 09:37:29 freyja immich[15054]: (node:15054) ExperimentalWarning: WASI is an experimental feature and might change at any time
Mar 15 09:37:29 freyja immich[15054]: (Use `node --trace-warnings ...` to show where the warning was created)
Mar 15 09:37:30 freyja immich[15054]: Starting api worker
Mar 15 09:37:30 freyja immich[15054]: Starting microservices worker
Mar 15 09:37:33 freyja immich[15054]: (node:15054) ExperimentalWarning: WASI is an experimental feature and might change at any time
Mar 15 09:37:33 freyja immich[15054]: (Use `node --trace-warnings ...` to show where the warning was created)
Mar 15 09:37:33 freyja immich[15079]: (node:15079) ExperimentalWarning: WASI is an experimental feature and might change at any time
Mar 15 09:37:33 freyja immich[15079]: (Use `node --trace-warnings ...` to show where the warning was created)
Mar 15 09:37:33 freyja immich[15054]: [Nest] 15054  - 03/15/2026, 9:37:33 AM     LOG [Microservices:WebsocketRepository] Initialized websocket server
Mar 15 09:37:33 freyja immich[15054]: Error: The database currently has VectorChord 1.1.1 activated, but the Postgres instance only has 1.0.0 available.
Mar 15 09:37:33 freyja immich[15054]:     This most likely means the extension was downgraded.
Mar 15 09:37:33 freyja immich[15054]:     If VectorChord 1.1.1 is compatible with Immich, please ensure the Postgres instance has this available.
Mar 15 09:37:33 freyja immich[15054]:     at /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/services/database.service.js:93:23
Mar 15 09:37:33 freyja immich[15054]:     at process.processTicksAndRejections (node:internal/process/task_queues:103:5)
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/repositories/database.repository.js:368:27
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/kysely.js:535:20
Mar 15 09:37:33 freyja immich[15054]:     at async DefaultConnectionProvider.provideConnection (/nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/driver/default-connection-provider.js:12:20)
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/repositories/database.repository.js:365:13
Mar 15 09:37:33 freyja immich[15054]: microservices worker error: Error: The database currently has VectorChord 1.1.1 activated, but the Postgres instance only has 1.0.0 available.
Mar 15 09:37:33 freyja immich[15054]:     This most likely means the extension was downgraded.
Mar 15 09:37:33 freyja immich[15054]:     If VectorChord 1.1.1 is compatible with Immich, please ensure the Postgres instance has this available., stack: Error: The database currently has VectorChord 1.1.1 activated, but the Postgres instance only has 1.0.0 available.
Mar 15 09:37:33 freyja immich[15054]:     This most likely means the extension was downgraded.
Mar 15 09:37:33 freyja immich[15054]:     If VectorChord 1.1.1 is compatible with Immich, please ensure the Postgres instance has this available.
Mar 15 09:37:33 freyja immich[15054]:     at /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/services/database.service.js:93:23
Mar 15 09:37:33 freyja immich[15054]:     at process.processTicksAndRejections (node:internal/process/task_queues:103:5)
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/repositories/database.repository.js:368:27
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/kysely.js:535:20
Mar 15 09:37:33 freyja immich[15054]:     at async DefaultConnectionProvider.provideConnection (/nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/node_modules/.pnpm/kysely@0.28.2/node_modules/kysely/dist/cjs/driver/default-connection-provider.js:12:20)
Mar 15 09:37:33 freyja immich[15054]:     at async /nix/store/pi723r7xwryjw8cjxpp4w5152k2rpqxz-immich-2.5.5/lib/node_modules/immich/dist/repositories/database.repository.js:365:13
Mar 15 09:37:33 freyja immich[15054]: microservices worker exited with code 1
Mar 15 09:37:33 freyja immich[15054]: Killing api process
Mar 15 09:37:33 freyja systemd[1]: immich-server.service: Main process exited, code=exited, status=1/FAILURE
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers


@dotlambda @jvanbruegge @Scrumplex @titaniumtown
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500029
