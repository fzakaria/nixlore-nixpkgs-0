From: "duckunix" <duckunix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: version 26.04.0.73 is not on Citrix's website anymore, only 26.04.0.105
Date: Tue, 30 Jun 2026 18:50:06 +0000
Message-ID: <537147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537147
X-GitHub-Login: duckunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Thanks for the great work on keeping this package up to date and working.  I update my flake.lock today, and when I tried to rebuild my system, it told me to go get v26.04.0.73.  As normal, this error message had the correct steps to resolve.  However, Citrix's website at https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html only has v26.04.105, not 73.

### Steps to reproduce

$ nix flake update
$ nixos-rebuild boot --impure --flake .#<hostname>

### Expected behaviour

Either successful rebuild if linuxx64-26.04.0.105.tar.gz has been pre-fetched to the store, or the nice error message with directions on how to resolve the issue.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/92n9v5x4abb62yzldih6ywrm21gzbzcc-linuxx64-26.04.0.73.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k409znnbbhx5nm9zdhxis43yvvcqq5lw-linuxx64-26.04.0.73.tar.gz
       Last 12 log lines:
       > In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
       > the 64-bit binaries, .tar.gz from:
       >
       > https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html
       >
       > (if you do not find version 26.04.0.73 there, try at
       > https://www.citrix.com/downloads/workspace-app/)
       >
       > Once you have downloaded the file, please use the following command and re-run the
       > installation:
       >
       > nix-prefetch-url file://$PWD/linuxx64-26.04.0.73.tar.gz
       For full logs, run:
         nix log /nix/store/92n9v5x4abb62yzldih6ywrm21gzbzcc-linuxx64-26.04.0.73.tar.gz.drv
```
### Additional context

I would be happy to write a patch if someone can point me to where I can RTFM to develop/test it correctly.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`

### Notify maintainers

@khaneliman @flacks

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537147
