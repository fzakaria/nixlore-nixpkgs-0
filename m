From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: security/reproducibility problem with native libraries/java installation
Date: Fri, 11 Sep 2026 19:14:40 +0000
Message-ID: <562371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562371
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Prismlauncher gives you an option to include native libraries, and specify the java version. On most Linux distributions and Windows, the path to these libraries and java do not change frequently. However, on NixOS they change with nearly every update, being a path to the store. This causes problems like Prismlauncher using older, ostensibly uninstalled versions of Java and/or native libraries. This could potentially be a security issue with Java. It is also a practical issue because the store paths should eventually get cleaned up, and then it is pointing to an invalid, cleaned up store location. This causes unexplicable crashes and failure states related to undefined, obsolete versions of native libraries & Java.

### Steps to reproduce

- Install prismlauncher on an older version of nixpkgs
- Detect and install java in the prismlauncher UI
- close prismlauncher
- update the system nixpkgs
- launch prismlauncher
- Java path will still point to the old java, and will use that store path instead of the newly installed version
- This will also occur with native libraries
- This occurs in global settings and in instance overrides

### Expected behaviour

- Installed java should point to /run/current-system/sw/bin/java25 or similar, something that won't change between updates
- native libraries should also do the same
- this should also apply to per-instance overrides

### Screenshots

https://github.com/user-attachments/assets/0a1e404b-8549-4302-b4af-843836844c72

### Relevant log output
```console
INCORRECT:

Java path is:
  /nix/store/4w4a1pfk094g6jz3baxr8cqflyshiml1-openjdk-25.0.2+10/bin/java
Java is version 25.0.2, using 64 (amd64) architecture, from N/A

CORRECT (after re-detecting Java):

Java path is:
  /nix/store/dasnfgbvb4nff68czbr0461hl924nbh7-openjdk-25.0.4.1+1/bin/java
Java is version 25.0.4.1, using 64 (amd64) architecture, from N/A
```
### Additional context

Again, this could potentially be a security issue and is definitely a reproducibility issue. Possible related issues:
#279003
#269017
#267463
#218221

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.05 (Yarara), 26.05.9440.6aefcda9401b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/6wjagmpgjy1c7k21478mz9ikw9r04d6c-nixos-26.05/nixos`

### Notify maintainers

@Minion3665 @Scrumplex @getchoo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562371
