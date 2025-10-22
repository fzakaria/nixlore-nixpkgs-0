From: "blind3dd" <blind3dd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The nixpkgs Go package has runtime components compiled with go1.25.0 but allows toolchain to be different versions and Version mismatches are treated as fatal errors instead of warnings.
Date: Wed, 22 Oct 2025 13:51:33 +0000
Message-ID: <454558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454558
X-GitHub-Login: blind3dd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The nixpkgs Go package has a fundamental version mismatch between its runtime components and toolchain that prevents Go code from compiling. The package incorrectly treats version mismatch warnings as fatal errors instead of warnings.

```
# internal/goarch
compile: version "go1.25.0" does not match go tool version "go1.23.8"
# internal/unsafeheader  
compile: version "go1.25.0" does not match go tool version "go1.23.8"
# sync/atomic
compile: version "go1.25.0" does not match go tool version "go1.23.8"
```

## Environment:
Platform: All platforms (x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin, etc.)
nixpkgs version: Tested on nixos-24.11 and nixpkgs master (2024-2025)
Go versions tested: go1.23.8, go1.25.2 - runtime always shows go1.25.0
System: macOS 15+ (but affects all platforms)

# Impact: Prevents Go development for all Nix users across all platforms

Standard Go behavior: In official Go installations, these version mismatches are warnings that don't prevent compilation

This is a packaging bug: The nixpkgs Go package should either ensure runtime/toolchain versions match, or treat mismatches as warnings

# Workarounds:
- **while in nix develop --accept-flake-config run the main.go and type exit to see the output 
- **Wait for nixpkgs to fix this upstream issue**
OR
- **Use Go installed directly on the system instead of nixpkgs Go package

**This prevents Go code from compiling on all platforms (tested on aarch64-darwin, affects all platforms).**
- **Impact**: Breaks Go development for all Nix users
- **Platform**: All platforms (x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin, etc.)

This is **not a macOS issue** - it's a **nixpkgs bug** that needs to be fixed for the entire community! 

### Steps to reproduce

# Steps to reproduce:
1. Create a Go project using the nixpkgs Go package (via flake.nix or shell.nix)
2. Set up a development environment with nix develop or similar
3. Run go run or go build on any Go source file
4. Observe that compilation fails with version mismatch errors
5. Expected behavior:
6. Version mismatches between runtime and toolchain should be treated as warnings (as they are in standard Go installations), since Go is designed to be backward compatible within major versions.
7. Actual behavior: Compilation fails with fatal errors like:

### Expected behaviour

go should be usable with go tools in IDE integrated environment or not treat Version mismatches between go and go tools as fatal errors as it makes go unusable.

### Screenshots

_No response_

### Relevant log output

```console
nix:emailai-dev-env) pawelbekmacbookm1max:emailai usualsuspectx$ go run cmd/emailai/main.go 
# internal/goarch
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/unsafeheader
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/byteorder
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/coverage/rtcov
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/asan
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/profilerecord
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/godebugs
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/goexperiment
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/goos
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/msan
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/trace/tracev2
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/itoa
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# cmp
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# math/bits
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# unicode
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# internal/cpu
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# unicode/utf8
compile: version "go1.25.0" does not match go tool version "go1.25.2"
# sync/atomic
compile: version "go1.25.0" does not match go tool version "go1.25.2"
```

### Additional context

## Additional context:
Root cause: The nixpkgs Go package has runtime components hardcoded to go1.25.0 but allows the toolchain to be different versions and after trying many other versions there is always fatal error in go package between go tool version and go version.

### System metadata

it is packaging bug for all platforms
...
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/454558
