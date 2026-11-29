From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expresslrs-configurator: cannot find python while flashing
Date: Sun, 29 Nov 2026 01:58:58 +0000
Message-ID: <594838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594838
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

ExpressLRS configurator thrown an error on the step 'Flashing firmware to device' when trying to flash a radio

### Steps to reproduce

1. Go into the 'Configurator' section.
2. Fill out the details (tried with an internal module for a Radiomaster Pocket with EdgeTX passthrough)
3. Press Flash, wait for the build..
4. Should error on 'Flashing firmware to device' step

### Minimal reproducer
```nix

```
### Expected behaviour

Should flash the firmware on the radio

### Screenshots

https://github.com/user-attachments/assets/439d1db0-f5c6-43ab-9bbb-fe9ac948b8eb

### Relevant log output
```console
{
  context: {
    data: '> python /home/dawoox/.config/ExpressLRS Configurator/firmwares/cloud/ExpressLRS/a9d4a9cb5b5687c4c9d7e9e7fbdf44ad93651da6/firmware/flasher.pyz --dir=/home/dawoox/.config/ExpressLRS Configurator/firmwares/binary-targets --fdir=/home/dawoox/.config/ExpressLRS Configurator/firmwares/cloud/ExpressLRS/a9d4a9cb5b5687c4c9d7e9e7fbdf44ad93651da6/firmware --target=radiomaster.tx_2400.pocket --tx --ssid=*** --password=*** --auto-wifi=60 --flash=etx'
  },
  level: 'info',
  message: 'logs stream output',
  timestamp: '2026-11-29T01:47:23.018Z'
}
{
  context: {
    flags: [
      [
        '--dir',
        '/home/dawoox/.config/ExpressLRS Configurator/firmwares/binary-targets'
      ],
      [
        '--fdir',
        '/home/dawoox/.config/ExpressLRS Configurator/firmwares/cloud/ExpressLRS/a9d4a9cb5b5687c4c9d7e9e7fbdf44ad93651da6/firmware'
      ],
      [ '--target', 'radiomaster.tx_2400.pocket' ],
      [ '--tx' ],
      [ '--ssid', '***' ],
      [ '--password', '***' ],
      [ '--auto-wifi', '60' ],
      [ '--flash', 'etx' ]
    ],
    flasherPath: '/home/dawoox/.config/ExpressLRS Configurator/firmwares/cloud/ExpressLRS/a9d4a9cb5b5687c4c9d7e9e7fbdf44ad93651da6/firmware/flasher.pyz'
  },
  level: 'info',
  message: 'flags',
  timestamp: '2026-11-29T01:47:23.018Z'
}
{
  context: {
    err: Error: python not found
        at xO.findPythonExecutable (/nix/store/r9dgzfwhk8ii8nmf6388fgvw7ymgg0gx-expresslrs-configurator-1.8.4/share/expresslrs-configurator/resources/app.asar/dist/main/webpack:/expresslrs-configurator/src/api/src/services/BinaryFlashingStrategy/TargetsJSONLoader/index.ts:50:32)
        at xO.runPythonScript (/nix/store/r9dgzfwhk8ii8nmf6388fgvw7ymgg0gx-expresslrs-configurator-1.8.4/share/expresslrs-configurator/resources/app.asar/dist/main/webpack:/expresslrs-configurator/src/api/src/library/Python/index.ts:44:25)
        at CO.run (/nix/store/r9dgzfwhk8ii8nmf6388fgvw7ymgg0gx-expresslrs-configurator-1.8.4/share/expresslrs-configurator/resources/app.asar/dist/main/webpack:/expresslrs-configurator/src/api/src/services/BinaryFlashingStrategy/CloudBinariesCache/index.ts:20:49)
        at HO.buildFlashFirmware (/nix/store/r9dgzfwhk8ii8nmf6388fgvw7ymgg0gx-expresslrs-configurator-1.8.4/share/expresslrs-configurator/resources/app.asar/dist/main/webpack:/expresslrs-configurator/src/api/src/services/BinaryFlashingStrategy/index.ts:655:13)
  },
  stack: [ undefined ],
  level: 'error',
  message: 'generic error',
  timestamp: '2026-11-29T01:47:23.019Z'
}
{
  context: {
    type: 'ERROR',
    step: 'FLASHING_FIRMWARE',
    substep: undefined,
    progress: undefined
  },
  level: 'info',
  message: 'build progress notification',
  timestamp: '2026-11-29T01:47:23.544Z'
}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261113.d5cc683`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-source`

### Notify maintainers

@asamonik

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
GitHub: https://github.com/NixOS/nixpkgs/issues/594838
