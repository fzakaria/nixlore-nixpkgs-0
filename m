From: "proItheus" <proItheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sox_ng: fail to evaluate on darwin due to LADSPA-sdk only available on linux
Date: Mon, 21 Sep 2026 18:35:26 +0000
Message-ID: <565619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565619
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

While `sox_ng` supports darwin, it's dependency `ladspa-sdk` only supports linux, causing this when attempting to run on mac. And even if using envvar to force eval, `ladspa-sdk` will fail to build on mac, which is reasonable since it has `lib.platform.linux` support.

```
      error: Refusing to evaluate package 'ladspa-sdk-1.17' in /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/pkgs/by-name/la/ladspa-sdk/package.nix:42 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "x86_64-linux"
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
         ]
```

### Steps to reproduce

`nix run nixpkgs#sox_ng` on darwin

### Expected behaviour

works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@fpletz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565619
