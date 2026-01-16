From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotnet: fix CS7035 error in azure-activedirectory-identitymodel for .NET 9
Date: Fri, 16 Jan 2026 16:38:56 +0000
Message-ID: <480750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480750
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When building dotnet-sdk_9, the build fails with error CS7035:
```
error CS7035: The specified version string '8.0.0.70116' does not conform to the recommended format - major.minor.build.revision
```
This error occurs in the azure-activedirectory-identitymodel-extensions-for-dotnet dependency during the source-build-externals step. The issue is that the fourth component of the version number (70116) exceeds the 16-bit limit (65535) for .NET version components.

## Solution

This PR adds a patch file that:

1. Adds a NoWarn=CS7035 parameter to the build flags
2. Creates a Directory.Build.props file in the azure-activedirectory-identitymodel-extensions-for-dotnet source directory with a NoWarn property

These changes tell the .NET compiler to ignore the CS7035 warning about the version format, allowing the build to proceed while maintaining the original version information.

## Notes

This issue highlights an inconsistency within Microsoft's own ecosystem, where the Azure Active Directory Identity Model Extensions library uses a version format that violates .NET's own versioning constraints (16-bit limit on version components).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480750
base-commit: fc676f83681b90c1108e3f7db4f1dc8494251e51
