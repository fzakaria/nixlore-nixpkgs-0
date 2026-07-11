From: "lehtlau" <lehtlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Unity editor modules fail to install because unzip library is missing
Date: Sat, 11 Jul 2026 01:32:40 +0000
Message-ID: <540573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540573
X-GitHub-Login: lehtlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Installing modules, like android build tools,  fail because the unzip library cannot be found . 

### Steps to reproduce

1. Install latest unity editor LTS 6.3
2. Add android tools module 
3. Docs, OpenJDK and Android SDK & NDK Tools install fails
4. See logs `cat ~/.config/unityhub/logs/info-log.json |tail -100`

### Expected behaviour

Installation of these modules should succeed

### Screenshots

_No response_

### Relevant log output

```console
{"level":"info","time":"2026-07-10T22:52:36.775Z","pid":25490,"moduleName":"Installer: android-open-jdk-17.0.9+9","msg":"Entered State: installation"}
{"level":"info","time":"2026-07-10T22:52:36.776Z","pid":25490,"moduleName":"hubFS","msg":"Command unzip not found in known locations, checking system PATH..."}
{"level":"warn","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"hubFS","msg":"which/where command failed for unzip Error: Command failed: which unzip\nwhich: no unzip in (/run/wrappers/bin:/usr/bin:/usr/sbin:/run/wrappers/bin:/home/lauri/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/lauri/.nix-profile/bin:/nix/profile/bin:/home/lauri/.local/state/nix/profile/bin:/etc/profiles/per-user/lauri/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)\n\n    at genericNodeError (node:internal/errors:985:15)\n    at wrappedFn (node:internal/errors:539:14)\n    at ChildProcess.exithandler (node:child_process:417:12)\n    at ChildProcess.emit (node:events:509:28)\n    at maybeClose (node:internal/child_process:1124:16)\n    at ChildProcess._handle.onexit (node:internal/child_process:306:5) {\n  code: 1,\n  killed: false,\n  signal: null,\n  cmd: 'which unzip',\n  stdout: '',\n  stderr: 'which: no unzip in (/run/wrappers/bin:/usr/bin:/usr/sbin:/run/wrappers/bin:/home/lauri/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/lauri/.nix-profile/bin:/nix/profile/bin:/home/lauri/.local/state/nix/profile/bin:/etc/profiles/per-user/lauri/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)\\n'\n}"}
{"level":"warn","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"UnityInstallerLinux","msg":"Error in deployZip: Error: Command 'unzip' not found in PATH or known locations: /usr/bin/unzip, /bin/unzip\n    at Object.which (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/hub-fs-DjZtN9TX.js:111:8)\n    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)\n    at async extractZipToDestination (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-B4Y6QTq9.js:182:20)\n    at async Object.installModule (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-B4Y6QTq9.js:95:4)\n    at async ModuleInstallerWorkflow.start (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/app-CKFRRJa6.js:35056:4)\n    at async InstallerItem.onInstallation (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/app-CKFRRJa6.js:35224:4)"}
{"level":"error","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"Installer: android-open-jdk-17.0.9+9","msg":"Installation failed. Reason: Error: Command 'unzip' not found in PATH or known locations: /usr/bin/unzip, /bin/unzip\n    at Object.which (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/hub-fs-DjZtN9TX.js:111:8)\n    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)\n    at async extractZipToDestination (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-B4Y6QTq9.js:182:20)\n    at async Object.installModule (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/unityInstaller_linux-B4Y6QTq9.js:95:4)\n    at async ModuleInstallerWorkflow.start (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/app-CKFRRJa6.js:35056:4)\n    at async InstallerItem.onInstallation (file:///nix/store/7sjx5ijh7yvnrp702xdn37pypx906kqw-unityhub-3.18.3/opt/unityhub/resources/app.asar/build/main/app-CKFRRJa6.js:35224:4)"}
{"level":"info","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"Installer: android-open-jdk-17.0.9+9","msg":"Exiting from State: Installation. Event: ERROR"}
{"level":"info","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"Installer: android-open-jdk-17.0.9+9","msg":"Transition to state \"install_failed\" on event \"ERROR\""}
{"level":"info","time":"2026-07-10T22:52:36.786Z","pid":25490,"moduleName":"Installation Manager","msg":"Update: install_failed"}
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/dglci4hwjqyasa8lkl7ppljmv5aw1viz-source`

### Notify maintainers

@huantianad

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540573
