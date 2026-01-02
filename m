From: "taylorfont" <taylorfont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bruno: build failure
Date: Fri, 02 Jan 2026 23:53:36 +0000
Message-ID: <476426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476426
X-GitHub-Login: taylorfont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting to rebuild after updating my flake, I have found that the build for `bruno` v 2.15.1 fails on Darwin.

### Steps to reproduce

1. add `bruno` in system packages, and set flake to unstable
2. attempt to build

### Expected behaviour

bruno builds successfully

### Screenshots

N/A

### Relevant log output
```console
┃ error: Cannot build '/nix/store/y47nllif3fkhwvwqwyplszmwy5icf8rq-bruno-2.15.1.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/pb9hx55k1hmmkmqcc9nbpvdb37riq9z8-bruno-2.15.1
┃        Last 25 log lines:
┃        > npm error 4 warnings and 3 errors generated.
┃        > npm error make: *** [canvas.target.mk:155: Release/obj.target/canvas/src/backend/Backend.o] Error 1
┃        > npm error gyp ERR! build error
┃        > npm error gyp ERR! stack Error: `make` failed with exit code: 2
┃        > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/lib/node_modules/npm/node_modules/n…
┃        > npm error gyp ERR! System Darwin 25.1.0
┃        > npm error gyp ERR! command "/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node" "/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs…
┃        > npm error gyp ERR! cwd /nix/var/nix/builds/nix-20676-141393393/source/node_modules/canvas
┃        > npm error gyp ERR! node -v v24.12.0
┃        > npm error gyp ERR! node-gyp -v v11.4.2
┃        > npm error gyp ERR! not ok
┃        > npm error node-pre-gyp ERR! build error
┃        > npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node /nix/store/q446nk127…
┃        > npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/var/nix/builds/nix-20676-141393393/source/node_modules/@mapbox/node-pre-gyp/…
┃        > npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:508:28)
┃        > npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
┃        > npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
┃        > npm error node-pre-gyp ERR! System Darwin 25.1.0
┃        > npm error node-pre-gyp ERR! command "/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/node" "/nix/var/nix/builds/nix-20676-141393393/s…
┃        > npm error node-pre-gyp ERR! cwd /nix/var/nix/builds/nix-20676-141393393/source/node_modules/canvas
┃        > npm error node-pre-gyp ERR! node -v v24.12.0
┃        > npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
┃        > npm error node-pre-gyp ERR! not ok
┃        > npm error Log files were not written due to an error writing to the directory: /nix/store/c8m6a9qdx3j5cxmm2byb6q4cmafr72lv-bruno-2.15.1-npm-deps/_lo…
┃        > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
┃        For full logs, run:
┃          nix log /nix/store/y47nllif3fkhwvwqwyplszmwy5icf8rq-bruno-2.15.1.drv
```
### Additional context

I am using `nh` to build my flake, but this happens with the nix-darwin rebuild command as well.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@gepbird @kashw2 @lucasew @mattpolzin @redyf @water-sucks @starsep

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476426
