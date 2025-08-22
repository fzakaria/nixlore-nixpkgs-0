From: "ThomasVitale" <ThomasVitale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm-ce: Missing "release" file causes incompatibilities with the Java ecosystem
Date: Fri, 22 Aug 2025 07:04:24 +0000
Message-ID: <435799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435799
X-GitHub-Login: ThomasVitale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `graalvm-ce` package is missing the `release` file which is part of the standard folder structure for an OpenJDK distribution. Among the other things, it is used by tools in the Java ecosystem to find and gather information from OpenJDK distributions. Visual Studio Code fails due to this missing file. See https://github.com/redhat-developer/vscode-java/issues/4142 for more information.

Other Nix packages for OpenJDK distributions like `temurin-bin-24` and `zulu24` are not affected by this bug as they contain the `release` file.

### Steps to reproduce

I have created a minimal project with instructions to reproduce the issue: https://github.com/ThomasVitale/vscode-java-nix-issue.

Main steps to execute in that project (assuming you have Nix installed with Flakes and new CLI enabled):

- `cd graalvm-ce`
- `nix develop`
- `cd $JAVA_HOME`
- `ls -l` 

Notice how there is no `release` file when using the `graalvm-ce` package.

Now start over from the root of the project:

- `cd zulu24`
- `nix develop`
- `cd $JAVA_HOME`
- `ls -l` 

Notice how there is a `release` file in that folder when using the `zulu24` package.

### Expected behaviour

I would expect the `graalvm-ce` package to include the `release` file, which is part of the non-Nix GraalVM distributions.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.13-200.fc41.aarch64, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.30.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7zkszyf3kdjjs3b3wvyqb1kqfvd2760d-nixpkgs/nixpkgs`
```

### Notify maintainers

@bennyandresen @hlolli @glittershark @ericdallo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435799
