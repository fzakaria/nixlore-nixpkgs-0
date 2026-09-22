From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive and drawy can't be installed together using nix profile
Date: Tue, 22 Sep 2026 17:07:59 +0000
Message-ID: <565931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565931
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

```
error: An existing package already provides the following file:

         "/nix/store/0k3cf9aqldmiyyw8amlwb2zybgm6sd3b-drawy-1.0.2/share/mime/icons"

       This is the conflicting file from the new package:

         "/nix/store/jbvdhgqd187mz2mqa8cz697iv6cb88kv-kdenlive-26.08.1/share/mime/icons"

       To remove the existing package:

         nix profile remove drawy

       The new package can also be added next to the existing one by assigning a different priority.
       The conflicting packages have a priority of 5.
       To prioritise the new package:

         nix profile add flake:nixpkgs#legacyPackages.x86_64-linux.kdePackages.kdenlive --priority 4

       To prioritise the existing package:

         nix profile add flake:nixpkgs#legacyPackages.x86_64-linux.kdePackages.kdenlive --priority 6
```

### Steps to reproduce

1. run `nix profile add nixpkgs#drawy nixpkgs#kdePackages.kdenlive`

another set of steps that creates the same error:
1. run `nix profile add nixpkgs#drawy`
2. run `nix profile add nixpkgs#kdePackages.kdenlive`

another one:
1. run `nix profile add nixpkgs#kdePackages.kdenlive`
2. run `nix profile add nixpkgs#drawy`

### Expected behaviour

both should get added to user nix profile

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zc9xvdvz642n6q20m04ixm30s98m6281-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565931
