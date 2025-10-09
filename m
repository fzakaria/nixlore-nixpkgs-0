From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: joplin-desktop
Date: Thu, 09 Oct 2025 11:27:44 +0000
Message-ID: <450249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450249
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p joplin-desktop

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/995301lywiiigaigaf07hdl58dgy7rzc-joplin-plugin-backup.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lcm736wkfbngvmvgxw97jbaxixmijdwd-joplin-plugin-backup
       Last 25 log lines:
       > npm error 3 warnings and 1 error generated.
       > npm error make: *** [node_sqlite3.target.mk:151: Release/obj.target/node_sqlite3/src/backup.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
       > npm error gyp ERR! System Darwin 24.6.0
       > npm error gyp ERR! command "/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node" "/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--module=/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64/node_sqlite3.node" "--module_name=node_sqlite3" "--module_path=/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=6" "--node_napi_label=napi-v6"
       > npm error gyp ERR! cwd /nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3
       > npm error gyp ERR! node -v v22.19.0
       > npm error gyp ERR! node-gyp -v v11.2.0
       > npm error gyp ERR! not ok
       > npm error node-pre-gyp ERR! build error
       > npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node /nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --module=/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64/node_sqlite3.node --module_name=node_sqlite3 --module_path=/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3/lib/binding/napi-v6-darwin-unknown-arm64 --napi_version=10 --node_abi_napi=napi --napi_build_version=6 --node_napi_label=napi-v6' (1)
       > npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
       > npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
       > npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1101:16)
       > npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:304:5)
       > npm error node-pre-gyp ERR! System Darwin 24.6.0
       > npm error node-pre-gyp ERR! command "/nix/store/7hnbd3z2flnqh17fh3sbk0srpn6zvzck-nodejs-22.19.0/bin/node" "/nix/var/nix/builds/nix-91539-1738469241/source/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build"
       > npm error node-pre-gyp ERR! cwd /nix/var/nix/builds/nix-91539-1738469241/source/node_modules/sqlite3
       > npm error node-pre-gyp ERR! node -v v22.19.0
       > npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
       > npm error node-pre-gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/j16gib6rgfgvaq2b2jk4g75cfs3mkzr2-joplin-plugin-backup-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run:
         nix log /nix/store/995301lywiiigaigaf07hdl58dgy7rzc-joplin-plugin-backup.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/q4dfpr4f7ydjhwcf6048ppyi22gqwdyd-source`

### Notify maintainers

    @fugidev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450249
