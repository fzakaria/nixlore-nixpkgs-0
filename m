From: "marcg03" <marcg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop
Date: Sun, 04 Jan 2026 10:07:56 +0000
Message-ID: <476811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476811
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- `mkdir vesktop-repro && cd vesktop-repo`
- create `default.nix` with the contents from below and adjust `system` as needed.
- `nix-build`

```nix
let
  nixpkgs = builtins.fetchTree {
    type = "tarball";
    url = "https://github.com/NixOS/nixpkgs/archive/fb7944c166a3b630f177938e478f0378e64ce108.tar.gz";
    narHash = "sha256-EgE0pxsrW9jp9YFMkHL9JMXxcqi/OoumPJYwf+Okucw=";
  };
  pkgs = import nixpkgs { system = "x86_64-linux"; };
in
pkgs.vesktop
```

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/318346439

### Relevant log output

```console
Running phase: buildPhase

> vesktop@1.6.3 build /build/source
> tsx scripts/build/build.mts

Using prebuilt libvesktop binaries. Run `pnpm buildLibVesktop` and build again to build from source - see README.md for more details
  • electron-builder  version=26.0.12 os=6.12.63
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electron-v38.7.1-linux-x64.zip
  • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
(node:685) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish
  • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
  ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
error: Cannot build '/nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nvq6gp3cl39x2vrjsygqic687jif4a64-vesktop-1.6.3
       Last 25 log lines:
       > node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > node_modules/url-join/bin/changelog: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > Finished pnpmConfigHook
       > Running phase: buildPhase
       >
       > > vesktop@1.6.3 build /build/source
       > > tsx scripts/build/build.mts
       >
       > Using prebuilt libvesktop binaries. Run `pnpm buildLibVesktop` and build again to build from source - see README.md for more details
       >   • electron-builder  version=26.0.12 os=6.12.63
       >   • loaded configuration  file=package.json ("build" field)
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
       >   • installing native dependencies  arch=x64
       >   • completed installing native dependencies
       >   • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
       >   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electron-v38.7.1-linux-x64.zip
       >   • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
       > (node:685) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
       > (Use `node --trace-deprecation ...` to show where the warning was created)
       >   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
       > Please see https://electron.build/publish
       >   • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
       >   ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
       For full logs, run:
         nix log /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv
```

### Additional context

The outputs of `nix log /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv` are [here](https://github.com/user-attachments/files/24421101/log.txt).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@getchoo 
@Scrumplex 
@vgskye 
@pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476811
