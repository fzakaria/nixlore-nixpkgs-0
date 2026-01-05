From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vesktop
Date: Mon, 05 Jan 2026 20:21:48 +0000
Message-ID: <477269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477269
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Set `programs.vesktop.enable = true;` in home-manager
2. Run `nixos-rebuild boot`
3. Build fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318346439

### Relevant log output

```console
error: Cannot build '/nix/store/wcc005xyy8i1l3dxgha3dn1ixgq8jv4h-vesktop-1.6.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8af04gcasnmjvjxivczlmzi3mg7hh0xd-vesktop-1.6.3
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
       > (node:694) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
       > (Use `node --trace-deprecation ...` to show where the warning was created)
       >   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
       > Please see https://electron.build/publish
       >   • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
       >   ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
       For full logs, run:
         nix log /nix/store/wcc005xyy8i1l3dxgha3dn1ixgq8jv4h-vesktop-1.6.3.drv
error: Cannot build '/nix/store/2v7v616qbw2znvqcb4v9y13skss5xipy-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hjy4lfz3bc4mx59xdq6wmxqi76ng5vbv-home-manager-path
error: Cannot build '/nix/store/v4xy5zhnsi5w6s92mbca8ppr5krx2g1c-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2wla30pjg3s4n7fxh5zbxqa62ih58c3i-home-manager-generation
error: Cannot build '/nix/store/mv65blnjbm8v9wq3b4bnhfccn38i3qks-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w3ngnbhlan6dn255dhwsbmfhjhmi61fn-user-environment
error: Cannot build '/nix/store/11afws9nspm00cj2nrlrx2ixsvqx56yf-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/niywhs2x4aw4w5501f4dr2ci2ydn3f4m-etc
error: Cannot build '/nix/store/fgn7dfx9my6qli4457q49nrwiyq5gdyd-nixos-system-snowfall-26.05.20260102.fb7944c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/annmfspmavbjf2fgga2lxv1b16m14lxg-nixos-system-snowfall-26.05.20260102.fb7944c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."snowfall".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@getchoo
@Scrumplex
@vgskye
@pluiedev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477269
