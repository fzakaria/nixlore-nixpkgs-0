From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: realvnc-vnc-viewer
Date: Mon, 22 Jun 2026 04:43:32 +0000
Message-ID: <534133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534133
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build .#realvnc-vnc-viewer

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/k1xs6nfwx2da1sgg3wp4yd4prp2rya4v-VNC-Viewer-7.15.1-Linux-x64.rpm.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/i7clqnpjj2pfx6fv3kq15wwivvk7ip51-VNC-Viewer-7.15.1-Linux-x64.rpm
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://downloads.realvnc.com/download/file/viewer.files/VNC-Viewer-7.15.1-Linux-x64.rpm
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download VNC-Viewer-7.15.1-Linux-x64.rpm from any mirror
       For full logs, run:
         nix log /nix/store/k1xs6nfwx2da1sgg3wp4yd4prp2rya4v-VNC-Viewer-7.15.1-Linux-x64.rpm.drv
error: Cannot build '/nix/store/ccnf19w2awv9nbfpkvcpb75qv15034cd-realvnc-vnc-viewer-7.15.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1pzih8w7hda7kggys6l1xdn3m04l51cd-realvnc-vnc-viewer-7.15.1
error: Build failed due to failed dependency
```

### Additional context

Realvnc removed open access to realvnc-vnc-viewer.
So this package should probably be deleted or marked as broken.
It is now called : `RealVNC-Connect-Viewer`.
I think a perfect plan would be : 
1. delete realvnc-vnc-viewer package (with assert message)
2. create package for RealVNC-Connect-Viewer (heavily based on the old realvnc-vnc-viewer)
3. update assert message to tell user to migrate to the new viewer (maybe needed to add in release note as breaking changes)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.11 (Zokor), 26.11.20260610.ec90ef2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260504_53ab7375`
 - nixpkgs: `/nix/store/y2v0ba58r18h4f94yza86clc53iaykwq-source`



### Notify maintainers

@emilytrau @jackyliu16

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534133
