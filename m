From: "DavidArsene" <DavidArsene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.jcef: keeps reference to openjdk25 in RPATH, increasing closure size by 650 MiB
Date: Wed, 29 Jul 2026 19:37:38 +0000
Message-ID: <547183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547183
X-GitHub-Login: DavidArsene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm not familiar with the build process for the JDKs, but I assume JBR / JCEF don't need the bootstrap(?) `openjdk25` that was used to build them during runtime.

### Steps to reproduce

```bash
$ nix why-depends --precise nixpkgs#jetbrains.jdk nixpkgs#openjdk25
/nix/store/nkfn1q742x9npm1scx10cd4qwrhajxgs-jetbrains-jdk-jcef-25.0.3-b508.4
└───lib/openjdk/lib/libjcef.so: …w-gcc-15.2.0-lib/lib:/nix/store/3zlsggw3b1vq3968pcmwhqpwnv914pv7-openjdk-25.0.4+1/lib/openjdk/li…
→ /nix/store/3zlsggw3b1vq3968pcmwhqpwnv914pv7-openjdk-25.0.4+1
```
I tested with `jetbrains.jdk` which is usually used directly, but it should reproduce for `jetbrains.jcef` too.

### Expected behaviour

`jetbrains.{jdk,jcef}` should be self-contained.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
- multi-user?: `yes`
- sandbox: `relaxed`
- version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
- nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`

### Notify maintainers

@aoli-al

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547183
