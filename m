From: "cris441git" <cris441git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vinegar: fails to launch on x86_64-linux
Date: Fri, 23 Oct 2026 16:52:49 +0000
Message-ID: <577947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577947
X-GitHub-Login: cris441git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Vinegar recognizes NixOS and does not boot, and tells the user that it requires nix-ld

### Steps to reproduce

1. Add vinegar to your packages
2. Configure vinegar
3. Launch vinegar

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.vinegar;
    };
}
```

### Expected behaviour

It was supposed to launch

### Screenshots

_No response_

### Relevant log output

```console
17:47:51 INF Logging to file path=/home/cris441/.cache/vinegar/logs/2026-10-23T17:47:51+01:00.log
17:47:51 INF System information cpu="Intel(R) Core(TM) i5-14400F" mem="31,1 GB" distro="NixOS 26.11 (Zokor) 26.11" display="KDE (wayland)"
17:47:51 INF DRM Devices cards="[unknown unknown]"
17:47:51 INF Acquiring user authentication
17:47:51 WRN Retrieving authenticated user failed err="credential manager missing"
17:47:51 INF Checking for updates
17:47:52 INF Using Deployment guid=version-7aaa6838d36c4448 channel=LIVE
17:47:52 INF Up to date guid=version-7aaa6838d36c4448
17:47:52 INF Applying FFlags
17:47:52 INF Setting up Wine first-time=false
17:47:52 INF wine: Updating Wine Prefix
17:47:52 WIN Could not start dynamically linked executable: /home/cris441/.local/share/vinegar/kombucha/bin/wine
17:47:52 WIN NixOS cannot run dynamically linked executables intended for generic
17:47:52 WIN linux environments out of the box. For more information, see:
17:47:52 WIN https://nix.dev/permalink/stub-ld
17:47:52 ERR Error! err="setup: exit status 127"
17:47:55 INF Goodbye!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/577947
