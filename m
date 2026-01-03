From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop
Date: Sat, 03 Jan 2026 18:27:56 +0000
Message-ID: <476669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476669
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I just ran `nix flake update` and tried rebuilding, and vesktop is now failing to build

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: file 'https://79e0f6a031ca6d9650034b607922ba45.r2.cloudflarestorage.com/prod-private/12bi8jcwh13jzy6wciqy0g1jrc3vhyf1-xwayland-24.1.9.nar.xz?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=a3dbe30d5899d83acf8f6aba77eb6f31%2F20260102%2Fauto%2Fs3%2Faws4_request&X-Amz-Date=20260102T143403Z&X-Amz-Expires=7200&X-Amz-SignedHeaders=host&X-Amz-Signature=a1ea1f7c2d770440a70668988a8c99ba0ad91575bfdcb70b8d53676f075633e9' does not exist in binary cache 'https://cache.garnix.io'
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
       >   • electron-builder  version=26.0.12 os=6.18.2-xanmod1
       >   • loaded configuration  file=package.json ("build" field)
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
       >   • installing native dependencies  arch=x64
       >   • completed installing native dependencies
       >   • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
       >   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electron-v38.7.1-linux-x64.zip
       >   • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
       > (node:699) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
       > (Use `node --trace-deprecation ...` to show where the warning was created)
       >   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
       > Please see https://electron.build/publish
       >   • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
       >   ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
       For full logs, run:
         nix log /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv
error: Cannot build '/nix/store/p43sya9skddlrlwbs4crvi616nzkdf1b-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f5vsv6a63c53w58jdfks9n06mam9h5cq-home-manager-path
error: Cannot build '/nix/store/nnck6pvmyjsgnlqvikwcwrgbwvk8g47i-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4ksxm1vkc0g1x7lmi9irp1pd5an7z8g2-home-manager-generation
error: Cannot build '/nix/store/zwg6k36x6xkadwgqfiqja59bqacrlpam-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hsb6x214slfxc79in720ghi2ai3b3z5z-user-environment
error: Cannot build '/nix/store/88nlp1i3wsq2yf8zykzhnx0kj4hp058x-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8j9m29h2h1zczp7482nblxxvlvzc4sh1-etc
error: Cannot build '/nix/store/3s5mlb4d6y5bp0yc47dg17d7xv9g50hb-nixos-system-void-26.05.20260102.fb7944c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/69r5iahgsyv0bfisg353h74ddq9fxydm-nixos-system-void-26.05.20260102.fb7944c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."void".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
error: Recipe `rebuild` failed on line 4 with exit code 1
```

### Additional context

_No response_

### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`
```

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476669
