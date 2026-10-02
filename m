From: "mfine000" <mfine000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breakpad
Date: Fri, 02 Oct 2026 03:12:48 +0000
Message-ID: <569271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569271
X-GitHub-Login: mfine000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

breakpad fails at the link step, which breaks noctalia-qs and
noctalia-shell (4.7.7) and the whole system build. Same failure on
26.11pre1082427.b4fd65b198c5.

make: *** [Makefile:4817: src/processor/microdump_stackwalk] Error 1

ld.bfd (binutils-2.46): undefined reference to
`vtable for google_breakpad::FastSourceLineResolver::Module'

The link command for microdump_stackwalk does not include
fast_source_line_resolver.o.

Possibly related: #541021 (breakpad: fix build on musl and modernise),
merged Jul 12. I haven't confirmed that it is the cause.

### Steps to reproduce

1. Use nixos-unstable (26.11pre1083223.c59305bab206), x86_64-linux.
2. Run: nix-build '<nixpkgs>' -A breakpad
3. The build fails at the link step:
   make: *** [Makefile:4817: src/processor/microdump_stackwalk] Error 1
   undefined reference to `vtable for google_breakpad::FastSourceLineResolver::Module'

### Expected behaviour

breakpad 2024.02.16 builds successfully, so packages that depend on it
(noctalia-qs, noctalia-shell) also build.
The build fails at the link step for src/processor/microdump_stackwalk:

undefined reference to `vtable for google_breakpad::FastSourceLineResolver::Module'
collect2: error: ld returned 1 exit status
make: *** [Makefile:4817: src/processor/microdump_stackwalk] Error 1

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11pre1082427.b4fd65b198c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n1axr0hmdj1nk8kam7399vghyfzjyjhi-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569271
