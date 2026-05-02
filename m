From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacsPackages.ghostel
Date: Sat, 02 May 2026 23:22:31 +0000
Message-ID: <515993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515993
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Attempt to build `emacsPackages.ghostel` on darwin

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/x66v33hjizpyzr9v64nc9yw4b5yp6jdj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configurePhase completed in 1 minutes 4 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
zig build flags: -j10 -Dcpu=baseline --release=safe
NO_COLOR=1 pkg-config --variable=targets gtk4
thread 28974658 panic: unhandled error
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/zig/LibCInstallation.zig:172:13: 0x100354403 in findNative (build)
            return error.DarwinSdkNotFound;
            ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/pkg/apple-sdk/build.zig:47:22: 0x100353a6f in addPaths (build)
        const libc = try std.zig.LibCInstallation.findNative(.{
                     ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/pkg/zlib/build.zig:18:9: 0x100360f97 in build (build)
        try apple_sdk.addPaths(b, lib);
        ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:25: 0x100300e87 in runBuild__anon_75021 (build)
        .error_union => try build_zig.build(b),
                        ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2195:40: 0x10055ec3b in dependencyInner__anon_135057 (build)
        sub_builder.runBuild(bz) catch @panic("unhandled error");
                                       ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:1999:35: 0x10043316f in lazyDependency__anon_120310 (build)
            return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
                                  ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/GhosttyFrameData.zig:57:29: 0x10036d45b in distResources (build)
        if (b.lazyDependency("zlib", .{
                            ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/GhosttyFrameData.zig:12:31: 0x10036cec7 in init (build)
    const dist = distResources(b);
                              ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/src/build/SharedDeps.zig:38:31: 0x10036e2f3 in init (build)
        .framedata = try .init(b),
                              ^
/nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/build.zig:49:46: 0x1003c66d7 in build (build)
    const deps = try buildpkg.SharedDeps.init(b, &config);
                                             ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:44: 0x100300ec3 in runBuild__anon_75022 (build)
        .error_union => try build_zig.build(b),
                                           ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2195:29: 0x1002e2413 in dependencyInner__anon_72333 (build)
        sub_builder.runBuild(bz) catch @panic("unhandled error");
                            ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2017:35: 0x1002c5597 in dependency__anon_67625 (build)
            return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
                                  ^
/nix/var/nix/builds/nix-38748-1142278769/source/build.zig:11:37: 0x1002a7a23 in build (build)
    const ghostty_dep = b.dependency("ghostty", .{
                                    ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2214:33: 0x100296aff in runBuild__anon_21193 (build)
        .void => build_zig.build(b),
                                ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/compiler/build_runner.zig:366:29: 0x10028ec73 in main (build)
        try builder.runBuild(root);
                            ^
/nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/start.zig:627:37: 0x100298e37 in main (build)
            const result = root.main() catch |err| {
                                    ^
???:?:?: 0x182fd5d53 in ??? (???)
???:?:?: 0x0 in ??? (???)
error: the following build command crashed:
.zig-cache/o/fa689afc15afdbe34299087fe611296b/build /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/bin/zig /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-38748-1142278769/source .zig-cache /nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z --seed 0x8a9c1713 -Zc090edff7173f940 -j10 -Dcpu=baseline --release=safe --verbose
```

### Additional context

This appears to be limited to darwin. I was able to build this package on x86_64-linux. 
The main ghostty package is marked as broken on darwin (#369788), perhaps this is related?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515993
