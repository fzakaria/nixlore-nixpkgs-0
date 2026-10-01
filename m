From: "DarkReaperBoy" <DarkReaperBoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cuda12.9-cuda_nvml_dev-12.9.79
Date: Thu, 01 Oct 2026 09:28:47 +0000
Message-ID: <568961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568961
X-GitHub-Login: DarkReaperBoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Linux 7.2.8 + cuda

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

i can't... 500 Internal Server Error - DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%cuda_nvml%', 2='10'] at /nix/store/2r2bc4703p0xgz5z0lm28fyj0dqbym3j-hydra-0.1.20260827.d1e8d11/libexec/hydra/lib/Hydra/Controller/Root.pm line 604

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/irq1ba2gvp21cbrakkm22rbcqa992r8i-cuda12.9-cuda_nvml_dev-12.9.79.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/03c6sajfqpikapn3ivmdc866y50kcg6w-cuda12.9-cuda_nvml_dev-12.9.79-stubs
         /nix/store/26ai5wlaggqdmh3ffcw1ly63wrwmmd7c-cuda12.9-cuda_nvml_dev-12.9.79-dev
         /nix/store/6mj029915y4fw64qpxq49i63wh8fa5ha-cuda12.9-cuda_nvml_dev-12.9.79
         /nix/store/8zmjr7vxa4znlh5dghsyz5v6cx4l1mzc-cuda12.9-cuda_nvml_dev-12.9.79-include
       Last 25 log lines:
       > patching script interpreter paths in /nix/store/6mj029915y4fw64qpxq49i63wh8fa5ha-cuda12.9-cuda_nvml_dev-12.9.79
       > postFixup: installing stub removal runpath hook
       > fixupCudaPropagatedBuildOutputsToOut: adding /nix/store/8zmjr7vxa4znlh5dghsyz5v6cx4l1mzc-cuda12.9-cuda_nvml_dev-12.9.79-include to propagatedBuildInputs of /nix/store/6mj029915y4fw64qpxq49i63wh8fa5ha-cuda12.9-cuda_nvml_dev-12.9.79
       > fixupCudaPropagatedBuildOutputsToOut: adding /nix/store/03c6sajfqpikapn3ivmdc866y50kcg6w-cuda12.9-cuda_nvml_dev-12.9.79-stubs to propagatedBuildInputs of /nix/store/6mj029915y4fw64qpxq49i63wh8fa5ha-cuda12.9-cuda_nvml_dev-12.9.79
       > automatically fixing dependencies for ELF files
       > {'add_existing': True,
       >  'append_rpaths': [PosixPath('$ORIGIN')],
       >  'extra_args': [],
       >  'ignore_missing': [],
       >  'keep_libc': False,
       >  'libs': [PosixPath('/nix/store/j7qx4s4mr17j1wqgvqdzj33lmrnzb387-gcc-16.2.0-lib/lib')],
       >  'paths': [PosixPath('/nix/store/26ai5wlaggqdmh3ffcw1ly63wrwmmd7c-cuda12.9-cuda_nvml_dev-12.9.79-dev'),
       >            PosixPath('/nix/store/8zmjr7vxa4znlh5dghsyz5v6cx4l1mzc-cuda12.9-cuda_nvml_dev-12.9.79-include'),
       >            PosixPath('/nix/store/03c6sajfqpikapn3ivmdc866y50kcg6w-cuda12.9-cuda_nvml_dev-12.9.79-stubs'),
       >            PosixPath('/nix/store/6mj029915y4fw64qpxq49i63wh8fa5ha-cuda12.9-cuda_nvml_dev-12.9.79')],
       >  'preserve_origin': False,
       >  'recursive': True,
       >  'relativize_rpath': False,
       >  'runtime_dependencies': [],
       >  'structured_logs': False}
       > searching for dependencies of /nix/store/03c6sajfqpikapn3ivmdc866y50kcg6w-cuda12.9-cuda_nvml_dev-12.9.79-stubs/lib/stubs/libnvidia-ml.so
       > setting RPATH to: $ORIGIN
       > auto-patchelf: 0 dependencies could not be satisfied
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/03c6sajfqpikapn3ivmdc866y50kcg6w-cuda12.9-cuda_nvml_dev-12.9.79-stubs/lib/stubs/libnvidia-ml.so
       > /nix/store/yzh0fbrlmkv6m2y6km6zn6mwnwdv51xf-multiple-outputs.sh: line 214: include stubs: invalid variable name
       For full logs, run:
         nix log /nix/store/irq1ba2gvp21cbrakkm22rbcqa992r8i-cuda12.9-cuda_nvml_dev-12.9.79.drv
error: Cannot build '/nix/store/dfvyimr8hvxmq86grz5wsp3xq5pjxksw-nvtop-3.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2b7w1vdbm92pb6wzwza87ycl2v2r5iiw-nvtop-3.3.2
error: Cannot build '/nix/store/7gs3ljv3fh4kcmgvd8d371m57lw8mckc-nvtop-3.3.2_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k35wgwil74xv15rzkqkcvi3isvymkha9-nvtop-3.3.2_fish-completions
error: Cannot build '/nix/store/msrr6syc39sbfgflib0iz1g97lcn311c-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r1f02i1jgvk3j0ich6acp2cys329xxsr-system-path
error: Cannot build '/nix/store/nhq98pa77jj78id0nh7v0vhxmz230bv0-nixos-system-nixos-26.11.20260929.b4fd65b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j2yi1sf6x440z5l8igmv8846mqdyh2x6-nixos-system-nixos-26.11.20260929.b4fd65b
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/nako/Documents/nixos/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

i don't do anything out of ordinary.

### System metadata

╰─❮ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

idk who.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568961
