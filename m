From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: Contains x86_64-linux binaries on aarch64-linux
Date: Sat, 02 Aug 2025 22:21:53 +0000
Message-ID: <430486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430486
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`pkgs.androidenv.composeAndroidPackages` fetches binaries for x86_64-linux even on a aarch64-linux target, which causes build processes to fail when using these tools.

### Steps to reproduce

1. Use `pkgs.androidenv.composeAndroidPackages` with `mkShellNoCC` and activate the nix-shell on an aarch64-linux host.
2. Use `file` on `/nix/store/${androidComposition.androidsdk}/libexec/android-sdk/build-tools/{build-tools-version}/aapt2`
3. `ELF 64-bit LSB pie executable, x86-64`


### Expected behaviour

I expected Nix to build a compatible Android toolchain for my aarch64 system, or to be marked unsupported for aarch64.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Google does not provide aarch64-linux prebuilt binaries, so this isn't unexpected, but I was somewhat excited that nix would be the solution to Android development on ARM Linux when I saw `androidenv.androidPkgs.androidsdk` list it as a supported platform.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-400.asahi.fc42.aarch64+16k, Fedora Linux Asahi Remix, 42 (Forty Two [Adams]), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/yakisxhc4jn2bqz45r1l6c7f4mrj83fv-nixpkgs/nixpkgs`

### Notify maintainers

@adrian-gierakowski @hadilq @johnrtitor @numinit @RossComputerGuy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430486
