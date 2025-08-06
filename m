From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geoclue2: occasional null pointer dereference
Date: Wed, 06 Aug 2025 19:34:26 +0000
Message-ID: <431553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431553
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

About ~10% of the time on my laptop after `nixos-rebuild switch`-ing, `geoclue` decides to dereference a null pointer.

### Steps to reproduce

No reproduction.

### Expected behaviour

No null pointer dereference

### Screenshots

_No response_

### Relevant log output

```console
I enabled asan and debug symbols, and got the following stack trace:


Aug 06 09:29:33 gavin-laptop-nixos-1 systemd[1]: Started Location Lookup Service.
░░ Subject: A start job for unit geoclue.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit geoclue.service has finished successfully.
░░ 
░░ The job identifier is 2298.
Aug 06 09:29:34 gavin-laptop-nixos-1 .geoclue-wrappe[1686]: Failed to query location: No WiFi networks found
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: WARNING: Unhandled message: interface=org.freedesktop.DBus, path=/org/freedesktop/DBus, member=ActivatableServicesChanged
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: WARNING: Unhandled message: interface=org.freedesktop.DBus, path=/org/freedesktop/DBus, member=ActivatableServicesChanged
Aug 06 15:29:10 gavin-laptop-nixos-1 .geoclue-wrappe[1686]: mm_object_get_path: assertion 'MM_IS_OBJECT (self)' failed
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: AddressSanitizer:DEADLYSIGNAL
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: =================================================================
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: ==1686==ERROR: AddressSanitizer: SEGV on unknown address 0x000000000000 (pc 0x7f19836f1d60 bp 0x7ffe1131d9d0 sp 0x7ffe1131d988 T0)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: ==1686==The signal is caused by a READ memory access.
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: ==1686==Hint: address points to the zero page.
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #0 0x7f19836f1d60 in g_str_hash (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x50d60) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #1 0x7f19836f0d88 in g_hash_table_remove (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x4fd88) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #2 0x5615ecd86201 in on_mm_object_removed ../src/gclue-modem-manager.c:949
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #3 0x7f1983654489 in g_closure_invoke (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x18489) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #4 0x7f19836694fa in signal_emit_unlocked_R.isra.0 (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x2d4fa) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #5 0x7f198366b039 in signal_emit_valist_unlocked (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x2f039) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #6 0x7f1983671177 in g_signal_emit_by_name (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x35177) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #7 0x7f198354e6c7 in on_notify_g_name_owner (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgio-2.0.so.0+0x14e6c7) (BuildId: cf63fe26fcfae54b8c28a520fcae77082ebfe745)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #8 0x7f1983654489 in g_closure_invoke (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x18489) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #9 0x7f19836694fa in signal_emit_unlocked_R.isra.0 (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x2d4fa) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #10 0x7f198366b039 in signal_emit_valist_unlocked (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x2f039) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #11 0x7f1983670e6c in g_signal_emit_valist (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x34e6c) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #12 0x7f1983670f3e in g_signal_emit (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x34f3e) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #13 0x7f1983658823 in g_object_dispatch_properties_changed (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x1c823) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #14 0x7f198365c619 in g_object_notify (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0+0x20619) (BuildId: 27d1ec0822212ca4ff536a257d159262705908a2)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #15 0x7f198353b4b1 in on_name_owner_changed (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgio-2.0.so.0+0x13b4b1) (BuildId: cf63fe26fcfae54b8c28a520fcae77082ebfe745)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #16 0x7f198352645f in emit_signal_instance_in_idle_cb (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgio-2.0.so.0+0x12645f) (BuildId: cf63fe26fcfae54b8c28a520fcae77082ebfe745)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #17 0x7f1983701248 in g_idle_dispatch (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x60248) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #18 0x7f1983703f6c in g_main_context_dispatch_unlocked (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x62f6c) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #19 0x7f19837062b7 in g_main_context_iterate_unlocked.isra.0 (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x652b7) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #20 0x7f1983706da6 in g_main_loop_run (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x65da6) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #21 0x5615ecd61d68 in main ../src/gclue-main.c:203
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #22 0x7f1982e2a4d7 in __libc_start_call_main (/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6+0x2a4d7) (BuildId: 3d3604f0bf1f8d0e1f8fd4aeb31d0221bd6699e3)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #23 0x7f1982e2a59a in __libc_start_main_alias_1 (/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6+0x2a59a) (BuildId: 3d3604f0bf1f8d0e1f8fd4aeb31d0221bd6699e3)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]:     #24 0x5615ecd3bda4 in _start (/nix/store/0wmxkqzw145ypq3n0k9y8g3dmdvhmk7g-geoclue-2.7.2/libexec/.geoclue-wrapped+0x30da4)
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: AddressSanitizer can not provide additional info.
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: SUMMARY: AddressSanitizer: SEGV (/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0+0x50d60) (BuildId: 4e4ff2c98cc7ff8251d9fc18f4488a5c88f1e7ad) in g_str_hash
Aug 06 15:29:10 gavin-laptop-nixos-1 geoclue[1686]: ==1686==ABORTING
Aug 06 15:29:10 gavin-laptop-nixos-1 systemd[1]: geoclue.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit geoclue.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
Aug 06 15:29:10 gavin-laptop-nixos-1 systemd[1]: geoclue.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

@7c6f434c @mimame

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431553
