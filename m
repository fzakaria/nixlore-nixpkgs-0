From: "Trashdepartment" <Trashdepartment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openimagedenoise
Date: Mon, 23 Mar 2026 16:43:39 +0000
Message-ID: <502713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502713
X-GitHub-Login: Trashdepartment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Build openimagedenoise with cuda support on linux x86_64
- Build fails when applying cuda.patch, specifically "Hunk number 1 FAILED at 53" (Hunk number 2 succeeds)

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Last 15 log lines:
       > Sourcing setup-cuda-hook
       > source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
       > source: added removeStubsFromRunpathHookRegistration to prePhases
       > Sourcing fix-elf-files.sh
       > Running phase: removeStubsFromRunpathHookRegistration
       > removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/5vw2d0q7msfx2bvsakxdwf389i29d98n-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/922qaxfmdgjhk64sx6gqx2iqdxkn3401-cuda.patch
       > patching file devices/CMakeLists.txt
       > Hunk #1 FAILED at 53.
       > Hunk #2 succeeded at 78 (offset 9 lines).
       > 1 out of 2 hunks FAILED -- saving rejects to file devices/CMakeLists.txt.rej
       For full logs, run:
         nix log /nix/store/rzbby6z1kskqw1wbpkva4rfn7z7ysm5l-openimagedenoise-2.4.1.drv
```

### Additional context

I'm running a custom kernel (cachyos lto zen4 from a flake), but my assumption is that this build failure is due to the failure to patch and wouldnt be a kernel problem. Im not familiar with hydra but im going to assume that hydra could not reproduce the build failure since it does not build with cuda support enabled. Also I'm using flakes instead of channels for my packages.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixosSmall"`
 - nixpkgs: `/nix/store/7zfii5hhdj5lhrv02bbsqj70vcgq3c0r-source`

### Notify maintainers


@LeshaInc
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
GitHub: https://github.com/NixOS/nixpkgs/issues/502713
