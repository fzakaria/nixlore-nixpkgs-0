From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Swift
Date: Tue, 07 Oct 2025 10:17:49 +0000
Message-ID: <449453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449453
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

This is coming in for me as a dependency of the [deadbeef](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/deadbeef/default.nix#L185) audio player app.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308137582

### Relevant log output

```console
/build/src/llvm-project/clang/include/clang/AST/Decl.h:151:16: warning: virtual method 'anchor' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
  151 |   virtual void anchor();
      |                ^
/build/src/llvm-project/clang/include/clang/AST/Decl.h:185:16: warning: virtual method 'anchor' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
  185 |   virtual void anchor();
      |                ^
/build/src/llvm-project/clang/include/clang/AST/Decl.h:4583:16: warning: virtual method 'anchor' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
 4583 |   virtual void anchor();
      |                ^
In file included from /build/src/swift/lib/AST/ASTContext.cpp:17:
In file included from /build/src/swift/include/swift/AST/ASTContext.h:29:
In file included from /build/src/swift/include/swift/AST/Types.h:24:
In file included from /build/src/swift/include/swift/AST/ExtInfo.h:24:
In file included from /build/src/swift/include/swift/AST/ClangModuleLoader.h:19:
In file included from /build/src/llvm-project/clang/include/clang/AST/DeclTemplate.h:20:
/build/src/llvm-project/clang/include/clang/AST/DeclCXX.h:3130:16: warning: virtual method 'anchor' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
 3130 |   virtual void anchor();
      |                ^
In file included from /build/src/swift/lib/AST/ASTContext.cpp:38:
In file included from /build/src/swift/include/swift/AST/ModuleDependencies.h:24:
In file included from /build/src/llvm-project/clang/include/clang/Tooling/DependencyScanning/DependencyScanningTool.h:13:
In file included from /build/src/llvm-project/clang/include/clang/Tooling/DependencyScanning/DependencyScanningWorker.h:17:
In file included from /build/src/llvm-project/clang/include/clang/Tooling/DependencyScanning/ModuleDepCollector.h:18:
In file included from /build/src/llvm-project/clang/include/clang/Serialization/ASTReader.h:29:
/build/src/llvm-project/clang/include/clang/Sema/Sema.h:1606:16: warning: virtual method 'anchor' is inside a 'final' class and can never be overridden [-Wunnecessary-virtual-specifier]
 1606 |   virtual void anchor();
      |                ^
7 warnings generated.
ninja: build stopped: subcommand failed.
```

### Additional context

Unfortunately only the last lines of log output were left in my terminal and the `nix log` output got overwritten by a second aborted attempt to run the build, but the failure was identical to that seen in the hydra build.

There is another [stale swift build failure issue](https://github.com/NixOS/nixpkgs/issues/401135) on here but it is unrelated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@dduan
@stephank
@trepetti
@Trundle

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449453
