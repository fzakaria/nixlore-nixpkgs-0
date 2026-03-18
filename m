From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openimagedenoise
Date: Wed, 18 Mar 2026 07:23:57 +0000
Message-ID: <500946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500946
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I wasn't sure if I would mess up the CI/CD by include (cuda) to specify that this is specifically a build failure that occurs with CUDA-enabled builds of openimagedenoise, which is pulled in by blender.

1. Nixpkgs on branch `nixos-unstable` commit cda48547b432 
2. `nix-build --arg config "{cudaSupport=true;allowUnfree=true;}" -A openimagedenoise`

errors because of failure to apply `cuda.patch`

I plan to submit a PR to fix this since the patch is pretty simple and I'm honestly surprised that the patch is failing to apply cleanly.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos-cuda.org/build/261424/nixlog/1

### Relevant log output

```console
[user@hostname:~/nixpkgs]$ nix-build --arg config "{cudaSupport=true;allowUnfree=true;}" -A openimagedenoise
this derivation will be built:
  /nix/store/rzbby6z1kskqw1wbpkva4rfn7z7ysm5l-openimagedenoise-2.4.1.drv
building '/nix/store/rzbby6z1kskqw1wbpkva4rfn7z7ysm5l-openimagedenoise-2.4.1.drv'...
Sourcing setup-cuda-hook
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
unpacking source archive /nix/store/5vw2d0q7msfx2bvsakxdwf389i29d98n-source
source root is source
Running phase: patchPhase
applying patch /nix/store/922qaxfmdgjhk64sx6gqx2iqdxkn3401-cuda.patch
patching file devices/CMakeLists.txt
Hunk #1 FAILED at 53.
Hunk #2 succeeded at 78 (offset 9 lines).
1 out of 2 hunks FAILED -- saving rejects to file devices/CMakeLists.txt.rej
error: Cannot build '/nix/store/rzbby6z1kskqw1wbpkva4rfn7z7ysm5l-openimagedenoise-2.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bx013yckj52fwg0n4wclwjvhllqxmjb9-openimagedenoise-2.4.1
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
         nix-store -l /nix/store/rzbby6z1kskqw1wbpkva4rfn7z7ysm5l-openimagedenoise-2.4.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05pre963917.5b2c2d84341b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/01khq96pqw16y2sg1v6l8q0qfgnhsijd-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500946
