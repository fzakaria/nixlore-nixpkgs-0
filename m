From: "cswimr" <cswimr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.yy0931.vscode-sqlite3-editor: Extension now ships pre-compiled binaries and attempts to chmod them; resulting in a read-only FS error
Date: Wed, 17 Dec 2025 23:55:10 +0000
Message-ID: <471841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471841
X-GitHub-Login: cswimr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The extension now ships pre-compiled binaries and attempts to chmod them; resulting in a read-only FS error. Even without this chmod attempt, I have a feeling that the binaries probably won't run outside of an fhs environment anyway, meaning that the extension's binaries will need compiled. See [this](https://github.com/yy0931/sqlite3-editor/tree/rust-backend) rust crate.

### Steps to reproduce

1. Install `vscode-extensions.yy0931.vscode-sqlite3-editor` into a VSCodium instance via `programs.vscode.extensions`.
2. Launch VSCodium and try to open any `.sqlite` file.
3. Get prompted with an `EROFS: read-only file system, '/home/<your_user>/.vscode-oss/extensions/yy0931.vscode-sqlite3-editor/bin/sqlite3-editor-linux-x64-musl'` error.

### Expected behaviour

The extension should just work.

### Screenshots

_No response_

### Relevant log output
```console
2025-12-17 18:47:18.176 [error] [Window] Error: EROFS: read-only file system, chmod '/home/cswimr/.vscode-oss/extensions/yy0931.vscode-sqlite3-editor/bin/sqlite3-editor-linux-x64-musl'
    at Object.chmodSync (node:fs:2062:11)
    at ya.connect (/nix/store/9pzs526z5hq0dc9vmqmdnq9dhiqh4148-vscode-extension-yy0931-vscode-sqlite3-editor-1.0.211/share/vscode/extensions/yy0931.vscode-sqlite3-editor/extension.js:111:868)
    at Object.openCustomDocument (/nix/store/9pzs526z5hq0dc9vmqmdnq9dhiqh4148-vscode-extension-yy0931-vscode-sqlite3-editor-1.0.211/share/vscode/extensions/yy0931.vscode-sqlite3-editor/extension.js:1138:7840)
    at DQ.$createCustomDocument (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:142:115166)
    at JA._doInvokeHandler (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:134124)
    at JA._invokeHandler (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:133868)
    at JA._receiveRequest (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:132583)
    at JA._receiveOneMessage (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:131635)
    at Bh.value (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:129559)
    at D._deliver (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:27:2937)
    at D.fire (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:27:3257)
    at Wo.fire (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:10937)
    at Bh.value (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:402:9287)
    at D._deliver (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:27:2937)
    at D.fire (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:27:3257)
    at Wo.fire (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:29:10937)
    at MessagePortMain.<anonymous> (file:///nix/store/skak42lrrg35x1knin0745al2jf860vq-vscodium-1.106.37943/lib/vscode/resources/app/out/vs/workbench/api/node/extensionHostProcess.js:402:7498)
    at MessagePortMain.emit (node:events:519:28)
    at Object.MessagePortMain._internalPort.emit (node:electron/js2c/utility_init:2:2949)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251215.1306659`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nv0f6mcdixfwhjqxnnrk3iwfvkgbrxjl-source`

### Notify maintainers

@ch4og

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471841
