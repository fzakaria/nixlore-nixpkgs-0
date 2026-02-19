From: "Foxi352" <Foxi352@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autopsy: fails to install on 25.11
Date: Thu, 19 Feb 2026 08:10:35 +0000
Message-ID: <492008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492008
X-GitHub-Login: Foxi352
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Autopsy does not install on NixOS 25.11 because of missing java bindings: ERROR: sleuthkit-4.12.1.jar not found.
If manually installing Sleuthkit from nixpkgs, it installs 4.14.0


### Steps to reproduce

nix-shell -p autopsy

### Expected behaviour

install package and all it's dependencies to a working state

### Screenshots

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/gv62j39k8zj17n2ljsi5096jndvljsvb-autopsy-4.21.0.drv
building '/nix/store/gv62j39k8zj17n2ljsi5096jndvljsvb-autopsy-4.21.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/j2jm0z5m9iq99gbs8fcl8mqazvpmdgia-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
---------------------------------------------
Checking prerequisites and preparing autopsy:
---------------------------------------------
/nix/store/6cmk0iy7zzymdcgffqjb1iczsyyvv3xn-autopsy-4.21.0 /build/source
Checking for PhotoRec...Checking for Java...Checking for Sleuth Kit Java bindings...ERROR: sleuthkit-4.12.1.jar not found in /usr/share/java/, /usr/local/share/java/, or the environment variable: 'TSK_JAVA_LIB_PATH': "/nix/store/59bimhxqx56wh975l3c28dii0a70gwdw-sleuthkit-4.14.0/share/java".
Please install the Sleuth Kit Java bindings file.
See https://github.com/sleuthkit/sleuthkit/releases.
error: Cannot build '/nix/store/gv62j39k8zj17n2ljsi5096jndvljsvb-autopsy-4.21.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6cmk0iy7zzymdcgffqjb1iczsyyvv3xn-autopsy-4.21.0
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/j2jm0z5m9iq99gbs8fcl8mqazvpmdgia-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > ---------------------------------------------
       > Checking prerequisites and preparing autopsy:
       > ---------------------------------------------
       > /nix/store/6cmk0iy7zzymdcgffqjb1iczsyyvv3xn-autopsy-4.21.0 /build/source
       > Checking for PhotoRec...Checking for Java...Checking for Sleuth Kit Java bindings...ERROR: sleuthkit-4.12.1.jar not found in /usr/share/java/, /usr/local/share/java/, or the environment variable: 'TSK_JAVA_LIB_PATH': "/nix/store/59bimhxqx56wh975l3c28dii0a70gwdw-sleuthkit-4.14.0/share/java".
       > Please install the Sleuth Kit Java bindings file.
       > See https://github.com/sleuthkit/sleuthkit/releases.
       For full logs, run:
         nix log /nix/store/gv62j39k8zj17n2ljsi5096jndvljsvb-autopsy-4.21.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`

### Notify maintainers

@zebreus 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492008
