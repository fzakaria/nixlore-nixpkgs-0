From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.15.1 -> 0.15.2
Date: Tue, 14 Oct 2025 20:15:17 +0000
Message-ID: <451789.c3403461992@nixpkgs.nixlore.dev>
In-Reply-To: <451789@nixpkgs.nixlore.dev>
References: <451789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451789#issuecomment-3403461992
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451789`
Commit: `f42908626b072c703d36e408f5c3d887cc83b30f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zigfetch

  :white_check_mark: 16 packages built:

- cargo-zigbuild
- findup
- ncdu
- owi
- pkgsZig.stdenv
- river-classic
- river-classic.man
- river-ultitile
- rivercarro
- superhtml
- waylock
- zf
- zig (zig_0_15)
- zig.doc (zig_0_15.doc)
- zigStdenv
- zls (zls_0_15)

---

Error logs: `x86_64-linux`

zigfetch
<pre>src/utils.zig:123:28: error: no field or member function named &#x27;read&#x27; in &#x27;fs.File.Reader&#x27;
    const read = try reader.read(file_buf);
                     ~~~~~~^~~~~
/nix/store/09yzmfr207ad618mcm5jdy344ih3nj8w-zig-0.15.2/lib/zig/std/fs/File.zig:1117:20: note: struct declared here
pub const Reader = struct {
                   ^~~~~~
referenced by:
    readConfigFile: src/config.zig:80:43
    main: src/main.zig:22:43
    4 reference(s) hidden; use &#x27;-freference-trace=6&#x27; to see all references
error: the following command failed with 1 compilation errors:
/nix/store/09yzmfr207ad618mcm5jdy344ih3nj8w-zig-0.15.2/bin/zig build-exe -lpci -OReleaseSafe -target native-native -mcpu baseline -Mroot=/build/source/src/main.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.IHhYo6beCl --name zigfetch --zig-lib-dir /nix/store/09yzmfr207ad618mcm5jdy344ih3nj8w-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 0/3 steps succeeded; 1 failed
install transitive failure
+- install zigfetch transitive failure
   +- compile exe zigfetch ReleaseSafe native-native 1 errors

error: the following build command failed with exit code 1:
.zig-cache/o/7c23d4982ddfad56185b72d3f1b400d0/build /nix/store/09yzmfr207ad618mcm5jdy344ih3nj8w-zig-0.15.2/bin/zig /nix/store/09yzmfr207ad618mcm5jdy344ih3nj8w-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.IHhYo6beCl --seed 0x48284707 -Z2eae30b06642fc8c -j24 -Dcpu=baseline --release=safe --verbose</pre>
