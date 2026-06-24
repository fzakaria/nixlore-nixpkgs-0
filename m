From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: redis-immich fails, service keeps erroring and restarting
Date: Wed, 24 Jun 2026 09:39:34 +0000
Message-ID: <534882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534882
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Immich service starts and runs, but crashes and restarts very often. I think this has something to do with the database versioning, but databases are not my area of expertise... Any help is appreciated :)

### Steps to reproduce

config at https://codeberg.org/jackr/nixos/src/branch/master/mods/immich.nix, happy to provide more logs if needed.

### Expected behaviour

Service doesn't kill itself every 10 seconds.

### Screenshots

_No response_

### Relevant log output
```console
`journalctl -eu redis-immich.service`

redis[370620]: Running mode=standalone, port=0.
redis[370620]: Server initialized
redis[370620]: Can't handle RDB format version 14
redis[370620]: Fatal error loading the DB, check server logs. Exiting.
```
```console
`journalctl -eu immich-server.service`

immich: Error: connect ENOENT /run/redis-immich/redis.sock
immich:     at PipeConnectWrap.afterConnect [as oncomplete] (node:net:1705:16) {
immich:   errno: -2,
immich:   code: 'ENOENT',
immich:   syscall: 'connect',
immich:   address: '/run/redis-immich/redis.sock'
immich: }
immich: Error: connect ENOENT /run/redis-immich/redis.sock
immich:     at PipeConnectWrap.afterConnect [as oncomplete] (node:net:1705:16) {
immich:   errno: -2,
immich:   code: 'ENOENT',
immich:   syscall: 'connect',
immich:   address: '/run/redis-immich/redis.sock'
immich: }
immich: missing 'error' handler on this Redis client
immich: missing 'error' handler on this Redis client
immich: microservices worker error: MaxRetriesPerRequestError: Reached the max retries per request limit (which is 20). Refer to "maxRetriesPerRequest" option for details., stack: MaxRetriesPerRequestError: Reached the max retries per request limit (which is 20). Refer to "maxRetriesPerRequest" option for details.
immich:     at Socket.<anonymous> (/nix/store/z5hs3f7qzcg7m20cp9v8ndgxi4y0yp1j-immich-2.7.5/lib/node_modules/immich/node_modules/.pnpm/ioredis@5.10.1/node_modules/ioredis/built/redis/event_handler.js:207:37)
immich:     at Object.onceWrapper (node:events:631:26)
immich:     at Socket.emit (node:events:509:28)
immich:     at Pipe.<anonymous> (node:net:350:12)
immich: microservices worker exited with code 1
immich: Killing api process
systemmich-server.service: Main process exited, code=exited, status=1/FAILURE
systemmich-server.service: Failed with result 'exit-code'.
systemmich-server.service: Consumed 5.609s CPU time over 17.332s wall clock time, 787.7M memory peak, 465B incoming IP traffic, 536B outgoing IP traffic.
systemmich-server.service: Scheduled restart job, restart counter is at 16.
systemarted Immich backend server (Self-hosted photo and video backup solution).
immich: (node:395318) ExperimentalWarning: WASI is an experimental feature and might change at any time
immich: (Use `node --trace-warnings ...` to show where the warning was created)
immich: Postgres notice: {
immich:   severity_local: 'WARNING',
immich:   severity: 'WARNING',
immich:   code: '01000',
immich:   message: 'database "immich" has a collation version mismatch',
immich:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
immich:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
immich:   file: 'postinit.c',
immich:   line: '486',
immich:   routine: 'CheckMyDatabase'
immich: }
immich: Postgres notice: {
immich:   severity_local: 'WARNING',
immich:   severity: 'WARNING',
immich:   code: '01000',
immich:   message: 'database "immich" has a collation version mismatch',
immich:   detail: 'The database was created using collation version 2.40, but the operating system provides version 2.42.',
immich:   hint: 'Rebuild all objects in this database that use the default collation and run ALTER DATABASE immich REFRESH COLLATION VERSION, or build PostgreSQL with the right library version.',
immich:   file: 'postinit.c',
immich:   line: '486',
immich:   routine: 'CheckMyDatabase'
immich: }
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jack/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jack/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jack/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jack/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`
```
### Notify maintainers

@jvanbruegge

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534882
