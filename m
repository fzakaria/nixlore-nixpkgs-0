From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xv: jasper (jpeg) dependency not pulled in
Date: Fri, 29 Aug 2025 15:51:54 +0000
Message-ID: <438296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438296
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As of the most recent `nixos-unstable`, the build of the `xv` package does not pull in `jasper`, and so jpeg viewing does not work, despite `jasper` being a dependency.

This may even be a Nix bug; see below.

### Steps to reproduce

I am using home-manager, and have `xv` in my `home.packages`.  As of the commit 20075955deac2583bb12f07151c2df830ef346b4, this worked perfectly.  The dependency `jasper` is installed and everything works.  However, when I updated to commit 8a6d5427d99ec71c64f0b93d45778c889005d9c2, `jasper` is no longer installed, so there is no jpeg support.

If I manually add `jasper` to `home.packages`, then it is detected and it builds correctly.  But my understanding of Nix was that it should be automatically pulled in since it is in the argument list.  The behavior seems to violate reproducibility, and indeed I had to bypass the cache to force it to rebuild when `jasper` is present.

### Expected behaviour

Jpeg support should have been compiled in because Jasper was included.

### Screenshots

_No response_

### Relevant log output

This is the start of the log as of a few days ago:

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dphcnq4l9sbqr8zap0rvbxs7qcxppmi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_P>
-- The C compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test XV_HAVE_FSANITIZE_LEAK
-- Performing Test XV_HAVE_FSANITIZE_LEAK - Success
-- Performing Test XV_HAVE_FSANITIZE_UNDEFINED
-- Performing Test XV_HAVE_FSANITIZE_UNDEFINED - Success
-- Performing Test XV_HAVE_MSVC_FSANITIZE_ADDRESS
-- Performing Test XV_HAVE_MSVC_FSANITIZE_ADDRESS - Failed
CMake version: 3.31.7
-- Looking for include file limits.h
-- Looking for include file limits.h - found
-- Performing Test XV_TRY_COMPILE_STRERROR
-- Performing Test XV_TRY_COMPILE_STRERROR - Success
-- Performing Test XV_TRY_COMPILE_SYSERRLIST
-- Performing Test XV_TRY_COMPILE_SYSERRLIST - Failed
-- Performing Test XV_TRY_COMPILE_NAMEMAX
-- Performing Test XV_TRY_COMPILE_NAMEMAX - Success
-- Found X11: /nix/store/qhvm95gw289avzqxyy1mlwgd4bv6bqxm-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so
-- Looking for XOpenDisplay in /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Found JPEG: /nix/store/qcy4z04nv25sbiw9l2kixvahh4xlcbcs-libjpeg-turbo-3.1.1/lib/libjpeg.so (found version "62")
-- Found Jasper: /nix/store/wl2hlzz927zwlg9msjd1jrg607j7wmp7-jasper-4.2.5-lib/lib/libjasper.so (found version "4.2.>
JASPER_INCLUDE_DIR: /nix/store/0ffqp4vz6i24k6kxzy9454fdc8j3fs35-jasper-4.2.5-dev/include
JASPER_INCLUDE_DIRS: /nix/store/0ffqp4vz6i24k6kxzy9454fdc8j3fs35-jasper-4.2.5-dev/include
JASPER_LIBRARY: /nix/store/wl2hlzz927zwlg9msjd1jrg607j7wmp7-jasper-4.2.5-lib/lib/libjasper.so
JASPER_LIBRARIES: /nix/store/wl2hlzz927zwlg9msjd1jrg607j7wmp7-jasper-4.2.5-lib/lib/libjasper.so;/nix/store/qcy4z04n>
```

And this is what I get now:
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7dphcnq4l9sbqr8zap0rvbxs7qcxppmi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_P>
-- The C compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test XV_HAVE_FSANITIZE_LEAK
-- Performing Test XV_HAVE_FSANITIZE_LEAK - Success
-- Performing Test XV_HAVE_FSANITIZE_UNDEFINED
-- Performing Test XV_HAVE_FSANITIZE_UNDEFINED - Success
-- Performing Test XV_HAVE_MSVC_FSANITIZE_ADDRESS
-- Performing Test XV_HAVE_MSVC_FSANITIZE_ADDRESS - Failed
CMake version: 3.31.7
-- Looking for include file limits.h
-- Looking for include file limits.h - found
-- Performing Test XV_TRY_COMPILE_STRERROR
-- Performing Test XV_TRY_COMPILE_STRERROR - Success
-- Performing Test XV_TRY_COMPILE_SYSERRLIST
-- Performing Test XV_TRY_COMPILE_SYSERRLIST - Failed
-- Performing Test XV_TRY_COMPILE_NAMEMAX
-- Performing Test XV_TRY_COMPILE_NAMEMAX - Success
-- Found X11: /nix/store/zk4nzc459hfcm0w0qzz289xsm9banwx7-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/r59pxk0zds4ap8frp8af6f91aykzkhay-libx11-1.8.12/lib/libX11.so
-- Looking for XOpenDisplay in /nix/store/r59pxk0zds4ap8frp8af6f91aykzkhay-libx11-1.8.12/lib/libX11.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Could NOT find JPEG (missing: JPEG_LIBRARY JPEG_INCLUDE_DIR) 
-- Could NOT find Jasper (missing: JPEG_LIBRARIES) (found version "4.2.5")
JasPer library not found
CMake Warning at CMakeLists.txt:175 (message):
  Disabling JPEG-2000 Support.


-- Could NOT find JPEG (missing: JPEG_LIBRARY JPEG_INCLUDE_DIR) 
CMake Warning at CMakeLists.txt:181 (message):
  Disabling JPEG-2000 Support.
```

### Additional context

Here is the Nix file:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/xv/xv/package.nix

`xv` is an unfree package so I have to use `allowUnfreePredicate` to build it.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7djj8mamb8ms7ig203m9ckrc3sz0myb8-nixpkgs/nixpkgs`
```

### Notify maintainers

I am the maintainer and can't figure this out.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438296
