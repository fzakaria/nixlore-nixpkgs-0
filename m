From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicati: Cannot build duplicati due to ngclient build failed with exit code 1 on aarch64-darwin
Date: Tue, 30 Jun 2026 11:57:22 +0000
Message-ID: <537023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537023
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Machine: Macbook m5 pro
System config: nix-darwin following nixpkgs on unstable branch 
- nixpkgs hash: sha256-EMzXKmnOtBQ2MnvpiNOm7E+kOMvdPrIKaeg52Tip2Uk=
- nix-darwin hash: sha256-rCPytmKNjctLloB6UgK5CRrHSwV4b0ygxtJLPPp8R14=
Error:
```
error: Cannot build '/nix/store/sfcwa1w4f1697j5d7g4hfncg5dhdn4vh-ngclient-0.0.225.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a4kdamnmqkf4bdivrrw85syb6bd1vgv5-ngclient-0.0.225
       Last 25 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing npmBuildHook
       > npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       >
       > > @duplicati/ngclient@0.0.225 build:prod
       > > bun run gen:font & ng build ngclient --configuration production
       >
       > $ ship-fg --src='./projects/ngclient/src' --out='./projects/ngclient/src/assets' --rootPath='./'
       > Following icons does not exist in font:
       >   [ "information" ]
       > Font & CSS (Generated/Compressed size): 14.03 KB/12.67 KB
       > Time taken:  121.42ms
       >
       >
       > ERROR: `npm run build:prod [...]` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build:prod) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/sfcwa1w4f1697j5d7g4hfncg5dhdn4vh-ngclient-0.0.225.drv
error: Cannot build '/nix/store/4967rsamcm1i041gfhjhgifr8cr3z7s9-duplicati-2.3.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b9ib4bp2jikp46kqrlw640l5ds2iy7lx-duplicati-2.3.0.3
error: Build failed due to failed dependency
error: Cannot build '/nix/store/48vn09kcjjxi13c8plikr2749py7m8jh-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v3ksk9w24bm6ccq3nwzfxpng4nl72s9l-system-applications
error: Cannot build '/nix/store/428n1r5qb5xz7l472vgrx7rdbklfgvhz-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wri57dw5g1cc1ccy4lw03b254jcqj24h-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/hlg45n8p666cvrihv1acr0vdsslas44h-darwin-system-26.11.a1fa429.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c70jnisd0x82qn2zrpdx68pr9r8v4j30-darwin-system-26.11.a1fa429
error: Cannot build '/nix/store/yfw33s149dyxym3zj69hb8gm4gxynf1j-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g2s4vx7jmfi58ffdcxcbq7rfyhggir3b-etc
error: Build failed due to failed dependency
```

### Steps to reproduce

Add duplicati as a pkg into `environment.systemPackages`, ran `sudo darwin-rebuild switch --flake .#` and I see that it fails with the error above

### Expected behaviour

The system should be rebuilt with no problem

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/sfcwa1w4f1697j5d7g4hfncg5dhdn4vh-ngclient-0.0.225.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a4kdamnmqkf4bdivrrw85syb6bd1vgv5-ngclient-0.0.225
       Last 25 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing npmBuildHook
       > npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
       >
       > > @duplicati/ngclient@0.0.225 build:prod
       > > bun run gen:font & ng build ngclient --configuration production
       >
       > $ ship-fg --src='./projects/ngclient/src' --out='./projects/ngclient/src/assets' --rootPath='./'
       > Following icons does not exist in font:
       >   [ "information" ]
       > Font & CSS (Generated/Compressed size): 14.03 KB/12.67 KB
       > Time taken:  121.42ms
       >
       >
       > ERROR: `npm run build:prod [...]` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build:prod) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/sfcwa1w4f1697j5d7g4hfncg5dhdn4vh-ngclient-0.0.225.drv
error: Cannot build '/nix/store/4967rsamcm1i041gfhjhgifr8cr3z7s9-duplicati-2.3.0.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b9ib4bp2jikp46kqrlw640l5ds2iy7lx-duplicati-2.3.0.3
error: Build failed due to failed dependency
error: Cannot build '/nix/store/48vn09kcjjxi13c8plikr2749py7m8jh-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v3ksk9w24bm6ccq3nwzfxpng4nl72s9l-system-applications
error: Cannot build '/nix/store/428n1r5qb5xz7l472vgrx7rdbklfgvhz-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wri57dw5g1cc1ccy4lw03b254jcqj24h-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/hlg45n8p666cvrihv1acr0vdsslas44h-darwin-system-26.11.a1fa429.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c70jnisd0x82qn2zrpdx68pr9r8v4j30-darwin-system-26.11.a1fa429
error: Cannot build '/nix/store/yfw33s149dyxym3zj69hb8gm4gxynf1j-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g2s4vx7jmfi58ffdcxcbq7rfyhggir3b-etc
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gv5yl4a5a02vd286nahimzhkxmvmdygn-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@nyanloutre
@Bot-wxt1221
@puiyq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537023
