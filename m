From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?androidenv.emulateApp:_default_argument_values_cause_=E2=80=9CE?= =?utf-8?q?rror:_Package_path_is_not_valid._Valid_system_image_paths_are:_?= =?utf-8?q?null=E2=80=9D?=
Date: Sun, 09 Nov 2025 19:28:02 +0000
Message-ID: <460128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460128
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Whenever I build a `androidenv.emulateApp` package and run `./result/bin/run-test-emulator`, the emulator fails to launch with exit status 1.

### Steps to reproduce

1. Create a file named `test-androidenv-emulateApp.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "876410c9740173fd940a8f59e74b19f0e07c9fcc";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "1g2443mw22i6kl8zfcqincrm90gzjviklvj5cs4p6wlh34kq5rrs";
      };
      pkgs = import nixpkgsDirectory {
        config = {
          allowUnfree = true;
          android_sdk.accept_license = true;
        };
      };
    in
    pkgs.androidenv.emulateApp {
      name = "test-androidenv-emulateApp";
    }
    ```
1. Build that Nix expression by running this command:

    ```bash
    nix-build <path to test-androidenv-emulateApp.nix>
    ```
1. Try to run the resulting `run-test-emulator` executable by running this command:

    ```bash
    ./result/bin/run-test-emulator
    ```
### Expected behaviour

The Android emulator starts successfully.

### Screenshots

_No response_

### Relevant log output
```console
Looking for a free TCP port in range 5554-5584
We have a free TCP port: 5554
[=======================================] 100% Fetch remote repository...       
Error: Package path is not valid. Valid system image paths are:
null
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251104.ca534a7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `not found`

### Notify maintainers

- @RossComputerGuy
- @numinit
- @johnrtitor
- @adrian-gierakowski
- @hadilq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460128
