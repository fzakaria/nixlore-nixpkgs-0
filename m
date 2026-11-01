From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: Window content is black on startup
Date: Sun, 01 Nov 2026 18:35:42 +0000
Message-ID: <581876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581876
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)
- Unstable (26.11)

### Describe the bug

When starting obsidian I get several error messages and then obsidian starts but everything within the windows decoration is black. The window reacts to CTRL+Q and quits. This started today. I have `system.autoUpgrade` enabled and rebooted within the last 1-2 days so this problem is likely very recent.

Here is the output when starting in a terminal
```
$ /nix/store/4nnrzx6icxz2rnv090i0r4f4lhbx1dv1-obsidian-1.14.5/bin/obsidian
GPU Acceleration disabled.
2026-11-01 18:25:13 Loaded updated app /home/user/.config/obsidian/obsidian-1.14.5.asar
2026-11-01 18:25:13 Checking for update using Github
2026-11-01 18:25:13 Success.
2026-11-01 18:25:13 Latest version is 1.14.5
2026-11-01 18:25:13 App is up to date.
(node:37588) UnhandledPromiseRejectionWarning: TypeError: Cannot read properties of undefined (reading 'defineProperty')
    at ./lib/renderer/api/web-frame.ts (node:electron/js2c/renderer_init:2:11478)
    at __webpack_require__ (node:electron/js2c/renderer_init:2:33895)
    at loader (node:electron/js2c/renderer_init:2:10382)
    at Object.webFrame (node:electron/js2c/renderer_init:2:1056)
    at node:electron/js2c/renderer_init:2:19921
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:37588) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 2)
(node:37588) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:37588) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)
(node:37588) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:37588) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 4)
(node:37588) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:37588) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 5)
(node:37588) UnhandledPromiseRejectionWarning: TypeError: i.webFrame[t] is not a function
    at node:electron/js2c/renderer_init:2:19932
    at IpcRendererInternal.<anonymous> (node:electron/js2c/renderer_init:2:14503)
    at IpcRendererInternal.emit (node:events:514:28)
    at Object.onMessage (node:electron/js2c/renderer_init:2:13588)
(node:37588) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 6)
```
This occurs with the stable (26.05) and unstable package. The above output is from the unstable package.
```
$ nix eval --raw nixpkgs#electron.version
43.8.3
```
### Steps to reproduce

$ obsidian

### Minimal reproducer
```nix

```
### Expected behaviour

obsidian displays notes

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.13, NixOS, 26.05 (Yarara), 26.05.13297.fa1373130d5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/krkqk1hzlrslzgwmb5glynra6dfc6i9p-nixos-26.05/nixos`

### Notify maintainers

@conradmearns
@zaninime
@kashw2
@w-lfchen
@prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581876
