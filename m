From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Wed, 05 Aug 2026 06:19:34 +0000
Message-ID: <537648.c5188290259@nixpkgs.nixlore.dev>
In-Reply-To: <537648@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#issuecomment-5188290259
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> I'm sorry I forgot about this PR. There is a bug in version 2.10: [BratishkaErik/ncdu#3](https://github.com/BratishkaErik/ncdu/issues/3)
> 
> I recommend updating to 2.11.0: https://github.com/BratishkaErik/ncdu/releases/tag/v2.11.0

Thanks for letting me know!

I simply updated the src hash and the zig deps has and got this error when building:
```
ncdu> zig build flags: -j16 --system zig-system-dir -Dcpu=baseline --release=safe
ncdu> zig env
ncdu> zig env
ncdu> thread 113 panic: reached unreachable code
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/debug.zig:420:14: 0x10caea9 in assert (std.zig)
ncdu>     if (!ok) unreachable; // assertion failure
ncdu>              ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/Io/Dir.zig:486:11: 0x16044da in openDirAbsolute (std.zig)
ncdu>     assert(path.isAbsolute(absolute_path));
ncdu>           ^
ncdu> /build/source/zig-system-dir/translate_c-0.0.0-Q_BUWgpXBwDWbTJQO9Ul01ZN4NJ4CEqQ4ZX1vLrcy38W/test/cases.zig:58:41: 0x15f6ecc in lowerCases (build.zig)
ncdu>     var dir = std.Io.Dir.openDirAbsolute(io, test_case_dir, .{ .iterate = true }) catch |err| {
ncdu>                                         ^
ncdu> /build/source/zig-system-dir/translate_c-0.0.0-Q_BUWgpXBwDWbTJQO9Ul01ZN4NJ4CEqQ4ZX1vLrcy38W/build.zig:131:41: 0x15f2e44 in build (build.zig)
ncdu>     @import("test/cases.zig").lowerCases(
ncdu>                                         ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/Build.zig:2264:33: 0x15f05ca in runBuild__anon_144928 (std.zig)
ncdu>         .void => build_zig.build(b),
ncdu>                                 ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/Build.zig:2245:29: 0x17049b4 in dependencyInner__anon_164603 (std.zig)
ncdu>         sub_builder.runBuild(bz) catch @panic("unhandled error");
ncdu>                             ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/Build.zig:2066:35: 0x171492b in dependency__anon_136029 (std.zig)
ncdu>             return dependencyInner(b, name, pkg.build_root, if (@hasDecl(pkg, "build_zig")) pkg.build_zig else null, pkg_hash, pkg.deps, args);
ncdu>                                   ^
ncdu> /build/source/build.zig:29:37: 0x1565cf5 in build (build.zig)
ncdu>     const translate_c = b.dependency("translate_c", .{});
ncdu>                                     ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/Build.zig:2264:33: 0x15658ba in runBuild__anon_34199 (std.zig)
ncdu>         .void => build_zig.build(b),
ncdu>                                 ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/compiler/build_runner.zig:463:29: 0x128d07d in main (build_runner.zig)
ncdu>         try builder.runBuild(root);
ncdu>                             ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/start.zig:699:88: 0x1292850 in callMain (std.zig)
ncdu>     if (fn_info.params[0].type.? == std.process.Init.Minimal) return wrapMain(root.main(.{
ncdu>                                                                                        ^
ncdu> /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig/std/start.zig:190:5: 0x12770e1 in _start (std.zig)
ncdu>     asm volatile (switch (native_arch) {
ncdu>     ^
ncdu> error: the following build command terminated with signal ABRT:
ncdu> .zig-cache/o/2bd45a149ef4cdfa3d0f96258b5de555/build /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/bin/zig /nix/store/j0yhl5hnz61i7g8plp0nx0hradbqd80a-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.bQXBzp53GT --seed 0x419261e -Zbd7989bba305e043 -j16 --system -Dcpu=baseline --release=safe --verbos
```
I don't know zig that much so I can't parse this issue fully, seems something related to opendir.
