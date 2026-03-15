From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Missing dependency causes Windows Build Support to fail installing
Date: Sun, 15 Mar 2026 21:21:54 +0000
Message-ID: <500218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500218
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When installing any Unity version (from my testing of at least 4 different editors) and enabling Windows Build Support (Mono) it will fail to install it, because it seemingly needs 7z for that, which it cant find anywhere. This seems to be a simple missing dependency.

### Steps to reproduce

1. Install UnityHub (or even just run it in a nix-shell)
2. Install a Unity version (example i tried is 2019.4.41f2) with "Windows Build Support (Mono)"
3. See it install everything fine, except for the Windows Build Support which fails with a generic error in the UI
4. Check your log at ~/.config/UnityHub/logs/info-log.json and see an error message about 7z missing

### Expected behaviour

It should unpack the download .pkg file and install correctly.

### Screenshots

_No response_

### Relevant log output
```console
{"timestamp":"2026-03-15T21:20:14.129Z","level":"info","moduleName":"Installer: windows-mono","pid":151850,"message":"Exiting from State: Validation. Event: VALIDATION_PASSED"}
{"timestamp":"2026-03-15T21:20:14.129Z","level":"info","moduleName":"Installer: windows-mono","pid":151850,"message":"Transition to state \"installation\" on event \"VALIDATION_PASSED\""}
{"timestamp":"2026-03-15T21:20:14.129Z","level":"info","moduleName":"Installer: windows-mono","pid":151850,"message":"Entered State: installation"}
{"timestamp":"2026-03-15T21:20:14.131Z","level":"info","moduleName":"hubFS","pid":151850,"message":"Command 7z not found in known locations, checking system PATH..."}
{"timestamp":"2026-03-15T21:20:14.138Z","level":"warn","moduleName":"hubFS","pid":151850,"message":"which/where command failed for 7z Error: Command failed: which 7z\nwhich: no 7z in (/run/wrappers/bin:/usr/bin:/usr/sbin:/run/wrappers/bin:/home/aki/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/aki/.nix-profile/bin:/nix/profile/bin:/home/aki/.local/state/nix/profile/bin:/etc/profiles/per-user/aki/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)\n\n    at genericNodeError (node:internal/errors:983:15)\n    at wrappedFn (node:internal/errors:537:14)\n    at ChildProcess.exithandler (node:child_process:417:12)\n    at ChildProcess.emit (node:events:519:28)\n    at maybeClose (node:internal/child_process:1101:16)\n    at Socket.<anonymous> (node:internal/child_process:456:11)\n    at Socket.emit (node:events:519:28)\n    at Pipe.<anonymous> (node:net:346:12)\n    at Pipe.callbackTrampoline (node:internal/async_hooks:130:17) {\n  code: 1,\n  killed: false,\n  signal: null,\n  cmd: 'which 7z',\n  stdout: '',\n  stderr: 'which: no 7z in (/run/wrappers/bin:/usr/bin:/usr/sbin:/run/wrappers/bin:/home/aki/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/aki/.nix-profile/bin:/nix/profile/bin:/home/aki/.local/state/nix/profile/bin:/etc/profiles/per-user/aki/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)\\n'\n}"}
{"timestamp":"2026-03-15T21:20:14.138Z","level":"warn","moduleName":"UnityInstallerLinux","pid":151850,"message":"Error in extractPkgFile: Error: Command '7z' not found in PATH or known locations: /usr/bin/7z, /bin/7z\n    at Object.which (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/hub-fs-BHXN6D9O.js:78:9)\n    at async extractPkgFile (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-Bgs77ZGF.js:193:26)\n    at async Object.installModule (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-Bgs77ZGF.js:96:7)\n    at async ModuleInstallerWorkflow.start (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/Bootstrap-CBGtIzBZ.js:79103:7)\n    at async InstallerItem.onInstallation (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/Bootstrap-CBGtIzBZ.js:79308:7)"}
{"timestamp":"2026-03-15T21:20:14.138Z","level":"error","moduleName":"Installer: windows-mono","pid":151850,"message":"Installation failed. Reason: Error: Command '7z' not found in PATH or known locations: /usr/bin/7z, /bin/7z\n    at Object.which (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/hub-fs-BHXN6D9O.js:78:9)\n    at async extractPkgFile (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-Bgs77ZGF.js:193:26)\n    at async Object.installModule (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-Bgs77ZGF.js:96:7)\n    at async ModuleInstallerWorkflow.start (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/Bootstrap-CBGtIzBZ.js:79103:7)\n    at async InstallerItem.onInstallation (file:///nix/store/dwlg5cdkk7lcdjahlbszrgngj029r16n-unityhub-3.16.3/opt/unityhub/resources/app.asar/build/main/Bootstrap-CBGtIzBZ.js:79308:7)"}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`

### Notify maintainers

@huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500218
