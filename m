From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monado: segfaults
Date: Tue, 21 Oct 2025 07:37:24 +0000
Message-ID: <454117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454117
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to run any of the monado binaries (gui, cli, service, and the fourth one) results in a segfault

### Steps to reproduce

1. Run `nix-shell -p monado`
2. Run `monado-service`
3. Segfault

### Expected behaviour

No segfault

### Screenshots

_No response_

### Relevant log output
```console
❯ monado-service
Segmentation fault         (core dumped) monado-service

❯ coredumpctl list
TIME                           PID  UID GID SIG     COREFILE EXE                                                                          SIZE
Tue 2025-10-21 00:31:18 PDT 760752 1000 100 SIGSEGV present  /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-service 1.4M
Tue 2025-10-21 00:31:22 PDT 760892 1000 100 SIGSEGV present  /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-gui     1.4M
Tue 2025-10-21 00:31:29 PDT 761074 1000 100 SIGSEGV present  /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-cli     1.4M
Tue 2025-10-21 00:31:40 PDT 761363 1000 100 SIGSEGV present  /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-service 1.4M

❯ gdb $(which monado-service) monado.dump
GNU gdb (GDB) 16.3
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-service...
(No debugging symbols found in /nix/store/cz0azg96jb95nnb1781wms8pckw8c7ww-monado-25.0.0/bin/monado-service)
[New LWP 760752]
Downloading separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/librt.so.1
Downloading 2.74 M separate debug info for /nix/store/8lxn5385zrbgamkn3gs0gih2lwgcz91g-systemd-minimal-libs-257.8/lib/libsystemd.so.0
Downloading 1.63 M separate debug info for /nix/store/8lxn5385zrbgamkn3gs0gih2lwgcz91g-systemd-minimal-libs-257.8/lib/libudev.so.1
Downloading 114.05 K separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgstapp-1.0.so.0
Downloading 1.14 M separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgstvideo-1.0.so.0
Downloading 672.82 K separate debug info for /nix/store/aqzvakz2i2j6nwzc47xmnrsff6wrkw7q-gstreamer-1.26.5/lib/libgstbase-1.0.so.0
Downloading 1.95 M separate debug info for /nix/store/aqzvakz2i2j6nwzc47xmnrsff6wrkw7q-gstreamer-1.26.5/lib/libgstreamer-1.0.so.0
Downloading 559.55 K separate debug info for /nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0
Downloading 1.59 M separate debug info for /nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0
Downloading 464.07 K separate debug info for /nix/store/wmaqf8a3d2hzljx92sckpa4ivzqh5dcm-dbus-1.14.10-lib/lib/libdbus-1.so.3
Downloading 9.73 K separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libdl.so.2
Downloading 79.89 K separate debug info for /nix/store/yb3bf4iyxzjhs51kgj3w7kw42ci9vx3n-wayland-1.24.0/lib/libwayland-client.so.0
Downloading 1.26 M separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libm.so.6
Downloading 4.13 M separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6
--Type <RET> for more, q to quit, c to continue without paging--c
Downloading 547.92 K separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2
Downloading 10.54 K separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libpthread.so.0
Downloading 22.55 K separate debug info for /nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgmodule-2.0.so.0
Downloading 73.38 K separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgstriff-1.0.so.0
Downloading 344.61 K separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgstpbutils-1.0.so.0
Downloading 776.02 K separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgstaudio-1.0.so.0
Downloading 330.36 K separate debug info for /nix/store/ikrmws6li21vawa2kj43yw6f8cpxgcq2-gst-plugins-base-1.26.5/lib/libgsttag-1.0.so.0
Downloading 962.80 K separate debug info for /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libmvec.so.1
Downloading 1.97 M separate debug info for /nix/store/gi615r79j260ihhzdkhrg6qva9wfrbyy-openssl-3.5.1/lib/libssl.so.3
Downloading 6.56 M separate debug info for /nix/store/gi615r79j260ihhzdkhrg6qva9wfrbyy-openssl-3.5.1/lib/libcrypto.so.3
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `monado-service'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007f9ec8de97c3 in google::protobuf::Message::GetTypeName[abi:cxx11]() const () from /nix/store/sn26jgp07pv1vahxqyjp5hkx1ybcznk5-protobuf-21.12/lib/libprotobuf.so.32
warning: File "/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0.8400.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libgobject-2.0.so.0.8400.4-gdb.py
line to your configuration file "/home/gavin/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/gavin/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
warning: File "/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/libglib-2.0.so.0.8400.4-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib".
(gdb) bt
#0  0x00007f9ec8de97c3 in google::protobuf::Message::GetTypeName[abi:cxx11]() const () from /nix/store/sn26jgp07pv1vahxqyjp5hkx1ybcznk5-protobuf-21.12/lib/libprotobuf.so.32
#1  0x00007f9ecfb39c5f in google::protobuf::MessageLite::ParseFromArray(void const*, int) () from /nix/store/64nnmwdia29gkgjg0y2yv0y51q3zix3i-protobuf-32.0/lib/libprotobuf-lite.so.32.0.0
#2  0x00007f9ec8db0735 in google::protobuf::EncodedDescriptorDatabase::Add(void const*, int) () from /nix/store/sn26jgp07pv1vahxqyjp5hkx1ybcznk5-protobuf-21.12/lib/libprotobuf.so.32
#3  0x00007f9ec8d55dcf in google::protobuf::DescriptorPool::InternalAddGeneratedFile(void const*, int) () from /nix/store/sn26jgp07pv1vahxqyjp5hkx1ybcznk5-protobuf-21.12/lib/libprotobuf.so.32
#4  0x00007f9ec8dc11d3 in google::protobuf::internal::AddDescriptorsRunner::AddDescriptorsRunner(google::protobuf::internal::DescriptorTable const*) ()
   from /nix/store/sn26jgp07pv1vahxqyjp5hkx1ybcznk5-protobuf-21.12/lib/libprotobuf.so.32
#5  0x00007f9ed445b72f in call_init (l=<optimized out>, argc=1, argv=0x7ffc16db2628, env=0x7ffc16db2638) at dl-init.c:74
#6  call_init (l=<optimized out>, argc=1, argv=0x7ffc16db2628, env=0x7ffc16db2638) at dl-init.c:26
#7  0x00007f9ed445b82d in _dl_init (main_map=0x7f9ed448f2e0, argc=1, argv=0x7ffc16db2628, env=0x7ffc16db2638) at dl-init.c:121
#8  0x00007f9ed4474be0 in _dl_start_user () from /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/ld-linux-x86-64.so.2
#9  0x0000000000000001 in ?? ()
#10 0x00007ffc16db49a6 in ?? ()
#11 0x0000000000000000 in ?? ()
(gdb)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOwOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454117
