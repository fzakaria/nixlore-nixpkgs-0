From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: attribute 'override' missing
Date: Thu, 30 Jul 2026 02:57:39 +0000
Message-ID: <547288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547288
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pkgs.brave.override {}` is currently broken. This is used by home-manager to setup commandLine arg via [`programs.brave`](https://github.com/nix-community/home-manager/blob/e705714e918c3b11affcdd15db2cbe3a070420a0/modules/programs/chromium.nix#L311).

### Steps to reproduce

```
    (brave.override {
      commandLineArgs = "--password-store=basic
              --enable-features=TouchpadOverscrollHistoryNavigation";
    })
```

### Expected behaviour

brave override should work.

### Screenshots

_No response_

### Relevant log output

```console
┃        error: attribute 'override' missing
┃        at /nix/store/s9p2v7wkjj20gmvv4qx9gb8x5ax40wn3-source/home/programs/web/brave.nix:18:12:
┃            17|   home.packages = with pkgs; [
┃            18|     (brave.override {
┃              |            ^
┃            19|       commandLineArgs = "--password-store=basic
```

### Additional context

track down the issue to https://github.com/NixOS/nixpkgs/pull/540488

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260729.0954f7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2

### Notify maintainers



---
@uskudnik @JeffLabonte @nasirhm @buckley310 @rachalaraj 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/547288
