From: "Green-D-683" <Green-D-683@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq: Hangs with all plugins failing to load on nixpkgs unstable
Date: Fri, 03 Apr 2026 17:41:09 +0000
Message-ID: <506354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506354
X-GitHub-Login: Green-D-683
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Logseq, when loaded from current NixOS Unstable, hangs while loading if any plugins are enabled, before the plugin loader times out, and all plugins fail to load. Reverting to the previous release (0.10.14) does not see the same issue.

I've opened [an issue with logseq upstream](https://github.com/logseq/logseq/issues/12493) as well, as I'm not sure where the problem is, and don't have the time to debug intensively at the moment.

### Steps to reproduce
```
$ nix run github:NixOS/nixpkgs#logseq
```
### Expected behaviour

Logseq opens without hanging, and with plugins

### Screenshots

https://github.com/user-attachments/assets/ffc88692-c3a0-48ac-8c3b-d9e6cd8455aa

### Relevant log output
```console
$ nix run github:NixOS/nixpkgs#logseq
(rsapi) init loggers
(node:1195839) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
17:47:54.060 › Logseq App(0.10.15) Starting... 
17:47:54.064 › restore proxy settings {:type "system"}
17:47:54.064 › set proxy to {:type "system"}
17:47:54.070 › :electron.git/set-auto-commit-interval 60
[1195839:0403/174754.192785:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[1195839:0403/174754.192800:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
[1195839:0403/174755.095070:ERROR:base/nix/mime_util_xdg.cc:139] Invalid mime.cache file does not contain null prior to ALIAS_LIST_OFFSET=44
Error occurred in handler for 'main': TypeError [ERR_INVALID_ARG_TYPE]: The "callback" argument must be of type function. Received an instance of Object
    at normalizeExecFileArgs (node:child_process:289:5)
    at execFile (node:child_process:327:40)
    at t.<computed> (node:electron/js2c/node_init:2:3013)
    at /nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/node_modules/dugite/build/lib/git-process.js:99:65
    at new Promise (<anonymous>)
    at GitProcess.execTask (/nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/node_modules/dugite/build/lib/git-process.js:82:34)
    at GitProcess.exec (/nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/node_modules/dugite/build/lib/git-process.js:60:21)
    at /nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/electron.js:14169:112
    at $G__108917$$.$G__108917__1$$ [as $cljs$core$IFn$_invoke$arity$1$] (/nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/electron.js:4107:175)
    at /nix/store/wf41d7zd1558w5l8j09farys5dqdmnii-logseq-0.10.15/share/logseq/resources/app/electron.js:13066:80 {
  code: 'ERR_INVALID_ARG_TYPE'
}
```
### Additional context

_No response_

### System metadata
```
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-23.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`
```
### Notify maintainers

@TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506354
