From: "mknudsen" <mknudsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: webkitgtk, missing libdrm
Date: Fri, 16 Aug 2024 07:12:48 +0000
Message-ID: <335044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335044
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p webkitgtk

### Build log

```
-- Found Libsecret: /nix/store/k1yzx1ykpwmhqvyr0j5fxvs9px7k92m7-glib-2.80.4-dev/include/gio-unix-2.0;/nix/store/k1yzx1ykpwmhqvyr0j5fxvs9px7k92m7-glib-2.80.4-dev/include;/nix/store/k1yzx1ykpwmhqvyr0j5fxvs9px7k92m7-glib-2.80.4-dev/include/glib-2.0;/nix/store/fm2kb8jvvc9s9nhi2gpr3jp6xxjxcvkq-glib-2.80.4/lib/glib-2.0/include;/nix/store/sxxr50x3n5vhxq4valfvzbkdsv1snskv-libsecret-0.21.4-dev/include/libsecret-1
-- Checking for module 'gobject-introspection-1.0'
--   Found gobject-introspection-1.0, version 1.80.1
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Found GI: /nix/store/r017z7wp1jczmwaszl90lmrxzyqrbdbg-gobject-introspection-1.80.1-dev/bin/g-ir-scanner (found version "1.80.1")
-- Found GIDocgen: /nix/store/2dv4gl8a6ly86z1rd5fn7xcwfbdl3mm7-gi-docgen-2024.1/bin/gi-docgen (found version "2024.1")
-- Could NOT find LibDRM (missing: LibDRM_INCLUDE_DIR LibDRM_LIBRARY) 
CMake Error at Source/cmake/OptionsGTK.cmake:320 (message):
  libdrm is required for USE_LIBDRM
Call Stack (most recent call first):
  Source/cmake/WebKitCommon.cmake:237 (include)
  CMakeLists.txt:21 (include)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/wkhf3wmq2s3n7542mm15gvri5win876j-webkitgtk-2.44.2+abi=4.0.drv' failed with exit code 1;
       last 10 log lines:
       > -- Found GIDocgen: /nix/store/2dv4gl8a6ly86z1rd5fn7xcwfbdl3mm7-gi-docgen-2024.1/bin/gi-docgen (found version "2024.1")
       > -- Could NOT find LibDRM (missing: LibDRM_INCLUDE_DIR LibDRM_LIBRARY)
       > CMake Error at Source/cmake/OptionsGTK.cmake:320 (message):
       >   libdrm is required for USE_LIBDRM
       > Call Stack (most recent call first):
       >   Source/cmake/WebKitCommon.cmake:237 (include)
       >   CMakeLists.txt:21 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix-store -l /nix/store/wkhf3wmq2s3n7542mm15gvri5win876j-webkitgtk-2.44.2+abi=4.0.drv'.
```

### Additional context

Am a nix noob, there was no obvious way for me to disable DRM support and try with that but i'm happy to try things / add more information. 

Same error seems to happen if I try to use the webkit based browser surf with `nix-shell -p surf`

### Notify maintainers

@bobby285271
@hedning
@jtojnar
@dasj19

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜  workspace nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1
  /nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info
copying path '/nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info' from 'https://cache.nixos.org'...
install: skipping file '/dev/fd/63', as it was replaced while being copied
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335044
