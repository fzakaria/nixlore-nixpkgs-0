From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghostel (darwin aarch64)
Date: Sun, 17 May 2026 17:18:14 +0000
Message-ID: <521306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521306
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I manage emacs through home-manager:
```
  programs.emacs = {
    enable = true;
    package =
      if pkgs.stdenv.isDarwin
      then pkgs.emacs-macport
      else pkgs.emacs;
    extraPackages = epkgs: [
      epkgs.vterm
      epkgs.ghostel
      epkgs.treesit-grammars.with-all-grammars
    ];
  };
```

Attempting to build this on darwin fails.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fxgiin60pfn8nshhpp3d3z7k77xcyvs8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
zig build flags: -j8 -Dcpu=baseline --release=safe
NO_COLOR=1 pkg-config --variable=targets gtk4
thread 25206857 panic: unhandled error
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/zig/LibCInstallation.zig:172:13: 0x1041edf57 in findNative (build)
            return error.DarwinSdkNotFound;
            ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/pkg/apple-sdk/build.zig:47:22: 0x1041ed5c3 in addPaths (build)
        const libc = try std.zig.LibCInstallation.findNative(.{
                     ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/pkg/zlib/build.zig:18:9: 0x1041fa34b in build (build)
        try apple_sdk.addPaths(b, lib);
        ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:25: 0x10419767b in runBuild__anon_75303 (build)
        .error_union => try build_zig.build(b),
                        ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2195:40: 0x10440475b in dependencyInner__anon_136441 (build)
        sub_builder.runBuild(bz) catch @panic("unhandled error");
                                       ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:1999:35: 0x1042d6a83 in lazyDependency__anon_121013 (build)
            return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
                                  ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/GhosttyFrameData.zig:57:29: 0x10420680f in distResources (build)
        if (b.lazyDependency("zlib", .{
                            ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/GhosttyFrameData.zig:12:31: 0x10420627b in init (build)
    const dist = distResources(b);
                              ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/SharedDeps.zig:38:31: 0x1042076a7 in init (build)
        .framedata = try .init(b),
                              ^
/nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/build.zig:49:46: 0x10425f627 in build (build)
    const deps = try buildpkg.SharedDeps.init(b, &config);
                                             ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:44: 0x1041976b7 in runBuild__anon_75304 (build)
        .error_union => try build_zig.build(b),
                                           ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2195:29: 0x104177d8f in dependencyInner__anon_72473 (build)
        sub_builder.runBuild(bz) catch @panic("unhandled error");
                            ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2017:35: 0x10415a397 in dependency__anon_67625 (build)
            return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
                                  ^
/nix/var/nix/builds/nix-72834-873525593/source/build.zig:16:37: 0x10413ba87 in build (build)
    const ghostty_dep = b.dependency("ghostty", .{
                                    ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2214:33: 0x10412aaff in runBuild__anon_21163 (build)
        .void => build_zig.build(b),
                                ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/compiler/build_runner.zig:366:29: 0x104122c73 in main (build)
        try builder.runBuild(root);
                            ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/start.zig:627:37: 0x10412ce37 in main (build)
            const result = root.main() catch |err| {
                                    ^
???:?:?: 0x18db22b97 in ??? (???)
???:?:?: 0x0 in ??? (???)
error: the following build command crashed:
.zig-cache/o/78e99e3d45ad694baa8b9b8101dabcb3/build /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/bin/zig /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-72834-873525593/source .zig-cache /nix/var/nix/builds/nix-72834-873525593/tmp.vIEq92h5ec --seed 0x7a6e3132 -Z9d3007969ad03102 -j8 -Dcpu=baseline --release=safe --verbose
```

### Additional context

It builds just fine on Linux.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`


### Notify maintainers

@Vonfry 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521306
