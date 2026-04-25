From: "msftyago" <msftyago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: scaling .png after drop pasting crash-terminates the program
Date: Sat, 25 Apr 2026 02:49:07 +0000
Message-ID: <513251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513251
X-GitHub-Login: msftyago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I was trying to scale an image in [GNU Gimp](https://search.nixos.org/packages?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=gimp) then i came across a critical bug that kept crashing the program.

This is from the moment i ran the program from terminal command, and tried to scale a .png layer using Scale tool, but it didn't scale, outputting GEGL warnings (but didn't terminate the program this time).
```bash
gimp: GEGL-WARNING: (../gegl/buffer/gegl-tile.c:124):gegl_tile_dup: runtime check failed: (! src->damage)
gimp: GEGL-WARNING: (../gegl/buffer/gegl-tile.c:124):gegl_tile_dup: runtime check failed: (! src->damage)
gimp: GEGL-WARNING: (../gegl/buffer/gegl-tile.c:124):gegl_tile_dup: runtime check failed: (! src->damage)
gimp: GEGL-WARNING: (../gegl/buffer/gegl-tile.c:124):gegl_tile_dup: runtime check failed: (! src->damage)
```
### Steps to reproduce

1. open .xcf binary
2. make few layers and lock their position
3. paste-drop a .png file
4. `shift` + `s` to scale
5. change the .png scale proportions and click scale

Program will crash or scales all of the layers or it won't scale at all.

### Expected behaviour

It should've scaled the .png layer separately from the project resolution and the other layers locked in place.

### Screenshots

https://github.com/user-attachments/assets/cc288c85-ea08-4100-adc1-bbd41c1c10a7

### Relevant log output
```console
<!-- Copy-paste this whole debug data to report to developers -->



GNU Image Manipulation Program version 3.0.4
git-describe: GIMP_3_0_4
Build: unknown rev 0 for linux
# C compiler #
gcc-14.3.0
# Libraries #
using babl version 0.1.116 (compiled against version 0.1.116)
using GEGL version 0.4.64 (compiled against version 0.4.64)
using GLib version 2.86.3 (compiled against version 2.86.3)
using GdkPixbuf version 2.44.4 (compiled against version 2.44.4)
using GTK+ version 3.24.51 (compiled against version 3.24.51)
using Pango version 1.57.0 (compiled against version 1.57.0)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8


> fatal error: Aborted

Stack trace:

/nix/store/w7s9cwz1kjaa9j7b9vb9dhrcij0cm6rc-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4e2) [0x7efccc5ca432]
/home/yago/.nix-profile/bin/gimp-3.0(+0x2e2dcc) [0x55d864ddfdcc]
/home/yago/.nix-profile/bin/gimp-3.0(+0x2e3468) [0x55d864de0468]
/home/yago/.nix-profile/bin/gimp-3.0(+0x2e6521) [0x55d864de3521]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(+0x419c0) [0x7efcca8419c0]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(+0x9caac) [0x7efcca89caac]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(gsignal+0x1e) [0x7efcca84190e]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(abort+0xdf) [0x7efcca828942]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(+0x240ee) [0x7efccbf760ee]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(g_log+0x8f) [0x7efccbfc1c6f]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libgobject-2.0.so.0(+0x3d2d5) [0x7efccc4ff2d5]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libgobject-2.0.so.0(g_type_register_static+0x4e) [0x7efccc4ff60e]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libgobject-2.0.so.0(g_enum_register_static+0x7b) [0x7efccc4dbeab]
/home/yago/.nix-profile/bin/gimp-3.0(gimp_message_severity_get_type+0x2f) [0x55d864c7171f]
/home/yago/.nix-profile/bin/gimp-3.0(+0x2e2bca) [0x55d864ddfbca]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(g_logv+0x24c) [0x7efccbfc18fc]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(g_log+0x8f) [0x7efccbfc1c6f]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(g_warn_message+0xbd) [0x7efccbfc3bad]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(gegl_tile_dup+0x178) [0x7efccbed41b8]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x60cc1) [0x7efccbecacc1]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x67126) [0x7efccbed1126]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x682d7) [0x7efccbed22d7]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x67ba2) [0x7efccbed1ba2]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x4fbd1) [0x7efccbeb9bd1]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x45b8d) [0x7efccbeafb8d]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x476a7) [0x7efccbeb16a7]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x49118) [0x7efccbeb3118]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x595dd) [0x7efccbec35dd]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x59a6c) [0x7efccbec3a6c]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/gegl-0.4/transformops.so(+0xaf21) [0x7efc9f87bf21]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/gegl-0.4/transformops.so(+0x9e84) [0x7efc9f87ae84]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x29f81) [0x7efccbe93f81]
/nix/store/00q429ldwksjw3v97xyp91z92q8x66cd-gegl-0.4.64/lib/libgegl-0.4.so.0(+0x2a0db) [0x7efccbe940db]
/nix/store/mg151w65chcirlr7398jrz916wrfh3gg-glib-2.86.3/lib/libglib-2.0.so.0(+0x998dd) [0x7efccbfeb8dd]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(+0x9a97a) [0x7efcca89a97a]
/nix/store/km4g87jxsqxvcq344ncyb8h1i6f3cqxh-glibc-2.40-218/lib/libc.so.6(+0x122d2c) [0x7efcca922d2c]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260314.e9f278f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/0f814xl6fp88wk51z1l4q4wj8vkx6bar-source`

### Notify maintainers

@jtojnar 👋🏻

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513251
