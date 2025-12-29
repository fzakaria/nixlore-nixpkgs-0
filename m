From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Mon, 29 Dec 2025 13:17:04 +0000
Message-ID: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I recently updated my system to nixos-unstable (which bumped scanservjs to v3.0.4). The module configuration for settings.host and settings.port is no longer respected.

The service ignores the configured values and falls back to defaults (listening on all interfaces :: / port 8080), whereas previously it listened on the specific localhost port I configured.

### Steps to reproduce

1. Use `nixos-unstable`.
2. Configure `scanservjs` with a custom port:
   ```nix
   services.scanservjs = {
     enable = true;
     settings = {
       host = "127.0.0.1";
       port = 8234;
     };
   };
   ```
3. Deploy/Rebuild.
4. Check logs. The service will listen on `:::8080` (default) instead of `127.0.0.1:8234`.

Note: Had no time to retry it with the minimal config, see my full config below. As changing back the package version to "2.27.1" (stable) fixed it, I think it should (not) work with the minimal repro example as well. 

### Expected behaviour

The service should listen on the configured host and port (e.g., `127.0.0.1:8234`).

### Screenshots

_No response_

### Relevant log output

```console
# BROKEN (New Version - Unstable v3.0.4):
Dec 26 17:06:24 nixsv scanservjs[226891]: [2025-12-26T16:06:23.993Z] INFO (server): scanservjs started listening: https://:::8080
Dec 26 17:06:18 nixsv systemd[1]: Started scanservjs.

# WORKING (Old Version - Stable/Previous v2.27.1):
Dec 20 11:37:51 nixsv scanservjs[951]: [2025-12-20T10:37:51.382Z] INFO (server): scanservjs started listening: https://127.0.0.1:8234
Dec 20 11:37:45 nixsv systemd[1]: Started scanservjs.
```

### Additional context

This is my full config I actually used, with some small changes for privacy:
```
{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
let
  copyFileToFooPaperlessAction = ''
    {
      name: 'Copy file to "Foo" Paperless',
      async execute(fileInfo) {
        const fs = require('fs');
        const path = require('path');

        const sourceFilePath = fileInfo.fullname; // e.g., 'data/output/scan_XYZ.pdf'

        // Ensure the source path is valid (optional but good practice)
        if (!sourceFilePath || typeof sourceFilePath !== 'string') {
            console.error('Invalid source file path received in fileInfo.fullname:', sourceFilePath);
            throw new Error('Invalid source file path received.');
        }
        if (!fs.existsSync(sourceFilePath)) {
             console.error('Source file does not exist:', sourceFilePath);
             throw new Error(`Source file does not exist: ''${sourceFilePath}`);
        }
         if (!fs.lstatSync(sourceFilePath).isFile()) {
             console.error('Source path is not a file:', sourceFilePath);
             throw new Error(`Source path is not a file: ''${sourceFilePath}`);
        }


        const fileName = path.basename(sourceFilePath); // e.g., 'scan_XYZ.pdf'

        const destinationDir = '/mnt/sandisk-2tb-ssd/services/paperless/consume';
        const destinationPath = path.join(destinationDir, fileName); // e.g., '/mnt/.../consume/scan_XYZ.pdf'

        if (!fs.existsSync(destinationDir)) {
          throw new Error(`Destination directory ''${destinationDir} does not exist.`);
        }

        // Copy the file
        // Using fs.promises.copyFile for slightly cleaner async/await syntax
        try {
          await fs.promises.copyFile(sourceFilePath, destinationPath);
          console.log(`File copied successfully from ''${sourceFilePath} to: ''${destinationPath}`);
        } catch (err) {
          console.error(`Error copying file from ''${sourceFilePath} to ''${destinationPath}:`, err);
          // Rethrow the error so scanservjs knows the action failed
          throw err;
        }
      }
    }
  '';
  copyFileToBarPaperlessAction = ''
    {
      name: 'Copy file to "Bar" Paperless',
      async execute(fileInfo) {
        const fs = require('fs');
        const path = require('path');

        const sourceFilePath = fileInfo.fullname; // e.g., 'data/output/scan_XYZ.pdf'

        // Ensure the source path is valid (optional but good practice)
        if (!sourceFilePath || typeof sourceFilePath !== 'string') {
            console.error('Invalid source file path received in fileInfo.fullname:', sourceFilePath);
            throw new Error('Invalid source file path received.');
        }
        if (!fs.existsSync(sourceFilePath)) {
             console.error('Source file does not exist:', sourceFilePath);
             throw new Error(`Source file does not exist: ''${sourceFilePath}`);
        }
         if (!fs.lstatSync(sourceFilePath).isFile()) {
             console.error('Source path is not a file:', sourceFilePath);
             throw new Error(`Source path is not a file: ''${sourceFilePath}`);
        }


        const fileName = path.basename(sourceFilePath); // e.g., 'scan_XYZ.pdf'

        const destinationDir = '/mnt/sandisk-2tb-ssd/services/paperless/consume/bar';
        const destinationPath = path.join(destinationDir, fileName); // e.g., '/mnt/.../consume/scan_XYZ.pdf'

        if (!fs.existsSync(destinationDir)) {
          throw new Error(`Destination directory ''${destinationDir} does not exist.`);
        }

        // Copy the file
        // Using fs.promises.copyFile for slightly cleaner async/await syntax
        try {
          await fs.promises.copyFile(sourceFilePath, destinationPath);
          console.log(`File copied successfully from ''${sourceFilePath} to: ''${destinationPath}`);
        } catch (err) {
          console.error(`Error copying file from ''${sourceFilePath} to ''${destinationPath}:`, err);
          // Rethrow the error so scanservjs knows the action failed
          throw err;
        }
      }
    }
  '';
in
{
  services.scanservjs = {
    enable = true;
    settings = {
      port = 8234;
    };
    stateDir = "/mnt/sandisk-2tb-ssd/services/scanservjs";
    extraActions = [
      copyFileToFooPaperlessAction
      copyFileToBarPaperlessAction
    ];
  };
  systemd.tmpfiles.rules = [
    "d /mnt/sandisk-2tb-ssd/services/scanservjs 0755 scanservjs scanservjs -"
  ];

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
  };
}
```

### System metadata

[root@nixsv:~]# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05.20251215.1306659`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/nv0f6mcdixfwhjqxnnrk3iwfvkgbrxjl-source`



### Notify maintainers

@chayleaf 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475043
