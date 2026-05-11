From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Mon, 11 May 2026 17:04:08 +0000
Message-ID: <518310.rc3220723695@nixpkgs.nixlore.dev>
In-Reply-To: <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev> <518310.patch.fd20a35f1ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#discussion_r3220723695
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  meta = {
> +    description = "Agent multiplexer that lives in your terminal";
> +    homepage = "https://github.com/ogulcancelik/herdr";
> +    changelog = "https://github.com/ogulcancelik/herdr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ kevinpita ];
> +    mainProgram = "herdr";
> +    platforms = lib.platforms.unix;

Builds fine on x86_64-linux, but fails on aarch64-darwin. Either need to fix that or scope to only linux.

```
herdr> error: failed to run custom build command for `herdr v0.5.5 (/nix/var/nix/builds/nix-15525-405469734/source)`
herdr>
herdr> Caused by:
herdr>   process didn't exit successfully: `/nix/var/nix/builds/nix-15525-405469734/source/target/release/build/herdr-89c460466efd8971/build-script-build` (exit status: 101)
herdr>   --- stdout
herdr>   cargo:rerun-if-changed=build.rs
herdr>   cargo:rerun-if-changed=vendor/libghostty-vt.vendor.json
herdr>   cargo:rerun-if-changed=vendor/libghostty-vt/build.zig
herdr>   cargo:rerun-if-changed=vendor/libghostty-vt/build.zig.zon
herdr>   cargo:rerun-if-changed=vendor/libghostty-vt/VERSION
herdr>   cargo:rerun-if-env-changed=LIBGHOSTTY_VT_OPTIMIZE
herdr>   cargo:rerun-if-env-changed=LIBGHOSTTY_VT_SIMD
herdr>
herdr>   --- stderr
herdr>   thread 31051595 panic: unhandled error
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/zig/LibCInstallation.zig:172:13: 0x1002019c7 in findNative (build)
herdr>               return error.DarwinSdkNotFound;
herdr>               ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/pkg/apple-sdk/build.zig:47:22: 0x100200fd3 in addPaths (build)
herdr>           const libc = try std.zig.LibCInstallation.findNative(.{
herdr>                        ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/pkg/zlib/build.zig:18:9: 0x100414d2b in build (build)
herdr>           try apple_sdk.addPaths(b, lib);
herdr>           ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:25: 0x10039a1ab in runBuild__anon_102081 (build)
herdr>           .error_union => try build_zig.build(b),
herdr>                           ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2195:40: 0x1003aab6f in dependencyInner__anon_102408 (build)
herdr>           sub_builder.runBuild(bz) catch @panic("unhandled error");
herdr>                                          ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:1999:35: 0x10027dee7 in lazyDependency__anon_85902 (build)
herdr>               return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
herdr>                                     ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/src/build/GhosttyFrameData.zig:57:29: 0x1001e5aff in distResources (build)
herdr>           if (b.lazyDependency("zlib", .{
herdr>                               ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/src/build/GhosttyFrameData.zig:12:31: 0x1001e556b in init (build)
herdr>       const dist = distResources(b);
herdr>                                 ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/src/build/SharedDeps.zig:38:31: 0x1001e6b53 in init (build)
herdr>           .framedata = try .init(b),
herdr>                                 ^
herdr>   /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt/build.zig:48:46: 0x1002423d3 in build (build)
herdr>       const deps = try buildpkg.SharedDeps.init(b, &config);
herdr>                                                ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/Build.zig:2215:44: 0x1001c6b03 in runBuild__anon_21426 (build)
herdr>           .error_union => try build_zig.build(b),
herdr>                                              ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/compiler/build_runner.zig:366:29: 0x1001bec73 in main (build)
herdr>           try builder.runBuild(root);
herdr>                               ^
herdr>   /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/start.zig:627:37: 0x1001c8e63 in main (build)
herdr>               const result = root.main() catch |err| {
herdr>                                       ^
herdr>   ???:?:?: 0x188617da3 in ??? (???)
herdr>   ???:?:?: 0x0 in ??? (???)
herdr>   error: the following build command crashed:
herdr>   .zig-cache/o/ca684f7a6502d7a357b37a750399ebe9/build /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/bin/zig /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-15525-405469734/source/vendor/libghostty-vt .zig-cache /nix/var/nix/builds/nix-15525-405469734/tmp.bVarpdPeZ6 --seed 0xe6821695 -Z5c29dea1c302b17c -Demit-lib-vt -Doptimize=ReleaseFast -Dsimd=true -Dtarget=aarch64-macos -Dversion-string=1.3.2-main+0a492fd
herdr>
herdr>   thread 'main' (31049531) panicked at build.rs:130:5:
herdr>   zig build for vendored libghostty-vt failed: exit status: 1
herdr>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
