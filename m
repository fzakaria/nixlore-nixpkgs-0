From: "sportshead" <sportshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils-unwrapped-all-targets: fails to locate libbfd-2.46.dylib on aarch64-darwin
Date: Sat, 23 May 2026 17:09:31 +0000
Message-ID: <523411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523411
X-GitHub-Login: sportshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`x86_64-unknown-linux-gnu-as` from `binutils-unwrapped-all-targets` on aarch64-darwin cannot find `lib/libbfd-2.46.dylib` and fails to run.

### Steps to reproduce

On darwin:
- `nix-build -A binutils-unwrapped-all-targets`
- `./result/bin/x86_64-unknown-linux-gnu-as`

### Expected behaviour

Running `x86_64-unknown-linux-gnu-as` from `binutils-unwrapped-all-targets` should allow it to find the correct shared libraries.

### Screenshots

_No response_

### Relevant log output
```console
$ nix-build -A binutils-unwrapped-all-targets && ./result/bin/x86_64-unknown-linux-gnu-as
/nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46
dyld[58062]: Library not loaded: /nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46/arm64-apple-darwin/x86_64-unknown-linux-gnu/lib/libbfd-2.46.dylib
  Referenced from: <72F076A2-71E7-3702-B938-B3FAEC27B71A> /nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46/bin/x86_64-unknown-linux-gnu-as
  Reason: tried: '/nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46/arm64-apple-darwin/x86_64-unknown-linux-gnu/lib/libbfd-2.46.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46/arm64-apple-darwin/x86_64-unknown-linux-gnu/lib/libbfd-2.46.dylib' (no such file), '/nix/store/wp76pfs3942yiqw9h3y32pw5i1gx9hwg-binutils-2.46/arm64-apple-darwin/x86_64-unknown-linux-gnu/lib/libbfd-2.46.dylib' (no such file)
Abort trap: 6              ./result/bin/x86_64-unknown-linux-gnu-as
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/1b9chdzygzqskm2dvbr3lvwhavhj3cir-nixpkgs/nixpkgs

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@Ericson2314 @lovesegfault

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523411
