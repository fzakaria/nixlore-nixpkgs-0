From: "juancnuno" <juancnuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firebase-tools: note: candidate expects 1 argument, 4 provided
Date: Sat, 10 Jan 2026 00:55:47 +0000
Message-ID: <478586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478586
X-GitHub-Login: juancnuno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I ran $ nix-shell -p firebase-tools and got a build error
```
error: Cannot build '/nix/store/75ldv1rlfhcgmlvrq1bi7gsqwh59cf2c-firebase-tools-15.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kr35qcmvixbfrbyi0zvl29bwi3m1k5yp-firebase-tools-15.1.0
       Last 25 log lines:
       > npm error ../../nan/nan_scriptorigin.h:50:54: note: there are 3 candidates
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:13: note: candidate 1: 'v8::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, int, int, bool, int, v8::Local<v8::Value>, bool, bool, bool, v8::Local<v8::Data>)'
       > npm error    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
       > npm error       |             ^~~~~~~~~~~~
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:39: note: no known conversion for argument 1 from 'v8::Isolate*' to 'v8::Local<v8::Value>'
       > npm error    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
       > npm error       |                          ~~~~~~~~~~~~~^~~~~~~~~~~~~
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 2: 'constexpr v8::ScriptOrigin::ScriptOrigin(const v8::ScriptOrigin&)'
       > npm error    63 | class V8_EXPORT ScriptOrigin {
       > npm error       |                 ^~~~~~~~~~~~
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 4 provided
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 3: 'constexpr v8::ScriptOrigin::ScriptOrigin(v8::ScriptOrigin&&)'
       > npm error /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 4 provided
       > npm error make: *** [re2.target.mk:165: Release/obj.target/re2/lib/addon.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
       > npm error gyp ERR! System Linux 6.18.3
       > npm error gyp ERR! command "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node" "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /build/source/node_modules/re2
       > npm error gyp ERR! node -v v24.12.0
       > npm error gyp ERR! node-gyp -v v11.4.2
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/fiqn3i50wfdg5yaam6ck29xalzfypsar-firebase-tools-15.1.0-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run:
         nix-store -l /nix/store/75ldv1rlfhcgmlvrq1bi7gsqwh59cf2c-firebase-tools-15.1.0.drv
```
### Steps to reproduce

Run nix-shell -p firebase-tools

### Expected behaviour

The build to succeed and be able to run firebase

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05pre923638.5912c1772a44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"lanzaboote, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/d01d36216haxp8i1j92x7ll2z8qvim30-nixos/nixos`

### Notify maintainers

@momeemt @sarahec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478586
