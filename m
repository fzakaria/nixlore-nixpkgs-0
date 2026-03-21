From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jdk11: package version doesn't match binary version
Date: Sat, 21 Mar 2026 20:25:05 +0000
Message-ID: <502023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502023
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Full version of jdk11 is 11.0.31+0, but when running `java -version` it reports `11.0.30`.

### Steps to reproduce

```
$ nix-build -A jdk11
/nix/store/sq7cqjh8dzkpblp5a6pdd5sa26yx473y-openjdk-11.0.31+0

$ ./result/bin/java -version
openjdk version "11.0.30" 2026-01-20
OpenJDK Runtime Environment (build 11.0.30+0-adhoc..source)
OpenJDK 64-Bit Server VM (build 11.0.30+0-adhoc..source, mixed mode)
```

### Expected behaviour

The package version should be identical to the version reported by the binary.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This also causes `nix-build -A gradle_9.test` to fail (the toolchains test specifically), because it compares the Java version reported by the JVM with the version from the nixpkgs.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`
```

### Notify maintainers

@NixOS/java 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502023
