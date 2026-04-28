From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix: Evaluation warnings when evaluating `nix.tests.simpleUefiSystemdBoot`
Date: Tue, 28 Apr 2026 14:37:32 +0000
Message-ID: <514435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514435
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to build `nix.tests.simpleUefiSystemdBoot`, I get evaluation warnings.

### Steps to reproduce

1. Create a file named `nix-tests-simple-uefi-systemd-boot.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "4b2eb49721ef6c36b65bd175546f60823142af18";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0919iv5p0rn7in90z7rs73479rdv1fwqfxbfaldrk9wmy7y84afr";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.nix.tests.simpleUefiSystemdBoot
    ```
1. Build that Nix expression by running this command:

    ```bash
    nix-build <path to nix-tests-simple-uefi-systemd-boot.nix>
    ```
### Expected behaviour

There are no evaluation warnings.

### Screenshots

_No response_

### Relevant log output
```console
evaluation warning: Scripted initrd is deprecated and scheduled for removal in 26.11. See the NixOS 26.05 release notes.
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/nix/store/f8a1sbbgb3s7rvw8psqcsnnsmxk5vqpr-hashed-password.root"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
/nix/store/932sl21rlqglkai4z2yay67v5zxd2yqk-vm-test-run-installer-simpleUefiSystemdBoot
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.83, NixOS, 25.11 (Xantusia), 25.11.9840.a4bf06618f0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/9df564facn4vqsg8w5sw8k3g82wha28s-nixos-25.11/nixos`

### Notify maintainers

- @Artturin
- @Ericson2314
- @lovesegfault
- @Mic92
- @philiptaron
- @roberth
- @tomberek
- @xokdvium
- @balsoft
- @infinisil
- @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514435
