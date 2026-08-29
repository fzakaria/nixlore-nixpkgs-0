From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-stable: NoSuchElementException
Date: Sat, 29 Aug 2026 17:04:28 +0000
Message-ID: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I started using the new naming scheme for `libreoffice` after seeing the following recent commit: https://github.com/NixOS/nixpkgs/pull/551328

The version is `libreoffice-26.2.5.2`.

After rebuilding my system, libreoffice consistently crashes silently without opening a GUI.

When running it from the command line, I get this error:

`swriter
terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'`

Things I have tried to resolve the problem:

- Renamed `~/.config/libreoffice` and restarted
-  `nix-collect-garbage -d`
- `swriter --safe-mode` (crashes with the same error message)
- Write the profile in `/tmp`, bypassing the user directory

A backtrace showed this:
```
configmgr::Access::getByHierarchicalName()
  ← comphelper::ConfigurationWrapper::getPropertyValue()
  ← desktop::Desktop::Init()
  ← InitVCL() ← soffice_main() ← main()
```
See the logs section below for the full output.

Here is Claude's analysis:

"During `Desktop::Init()` — the very first stage of startup, before any window is even created — LibreOffice tries to read a configuration property via the `officecfg` system, and `configmgr` can't find it in the registry at all, so it throws `NoSuchElementException`. Critically, this call site (`comphelper::detail::ConfigurationWrapper::getPropertyValue`) doesn't wrap it in a try/catch, so it's fatal rather than falling back to a default.

This is a missing registry schema/data entry in the built package itself — not your profile, not your config, not corruption. Some `officecfg-generated accessor` is looking for a config key that this particular `libreoffice-26.2.5.2` derivation simply doesn't ship a default for. That's exactly the kind of thing that can slip through if the fresh/still → stable consolidation accidentally dropped or mismatched an `officecfg` data file (`.xcd`) during the build/merge script rewrite."

### Steps to reproduce

1. Install package `libreoffice-stable` version `26.2.5.2` from the `nixos-unstable` branch, on Nixos 26.11 (Gnome Desktop)
2. Attempt to open LO Writer from the GUI, and observe the app silently crash. Try the same with every other LO app.
3. Try to open it from the terminal, using either `soffice` or `soffice --safe-mode` and observer the error message: `terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'`

See below for more logs.

### Expected behaviour

The `libreoffice-26.2.5.2` GUI should open when launched from the Gnome DE or the terminal.

### Screenshots

_No response_

### Relevant log output
```console
soffice --safe-mode
terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'

swriter -env:UserInstallation=file:///tmp/lo-test-profile
warn:desktop.app:50955:50955:unotools/source/ucbhelper/localfilehelper.cxx:86: error removing directory file:///tmp/lo-test-profile/user/extensions
terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'

swriter 2>&1 | tee ~/lo-crash.log
terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'

nix store verify --all
# no output

gdb --args $(echo /nix/store/*-libreoffice-*/lib/libreoffice/program/soffice.bin) --writer -env:UserInstallation=file:///tmp/lo-test-profile
GNU gdb (GDB) 17.2
Copyright (C) 2025 Free Software Foundation, Inc.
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
Reading symbols from /nix/store/094yiabyy901dlk6hi4blvk2ayvdblbb-libreoffice-26.2.5.2-wrapped/lib/libreoffice/program/soffice.bin...
(No debugging symbols found in /nix/store/094yiabyy901dlk6hi4blvk2ayvdblbb-libreoffice-26.2.5.2-wrapped/lib/libreoffice/program/soffice.bin)
(gdb) run
Starting program: /nix/store/094yiabyy901dlk6hi4blvk2ayvdblbb-libreoffice-26.2.5.2-wrapped/lib/libreoffice/program/soffice.bin /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/soffice.bin /nix/store/ha6qrvwj82n8v83pxl0r0cf193kbmzl5-libreoffice-26.2.1.2/lib/libreoffice/program/soffice.bin /nix/store/xbqj26kq2mr6k38bbk9h8xcxwk2hm5x2-libreoffice-26.2.1.2-wrapped/lib/libreoffice/program/soffice.bin --writer -env:UserInstallation=file:///tmp/lo-test-profile
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libthread_db.so.1".
⚠️ warning: File "/nix/store/msrf7lbwkxmzw9igyxjbhz9qc8097yvc-glib-2.88.3/lib/libgobject-2.0.so.0.8800.3-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/msrf7lbwkxmzw9igyxjbhz9qc8097yvc-glib-2.88.3/lib/libgobject-2.0.so.0.8800.3-gdb.py
line to your configuration file "/home/timotheos/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/timotheos/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
⚠️ warning: File "/nix/store/msrf7lbwkxmzw9igyxjbhz9qc8097yvc-glib-2.88.3/lib/libglib-2.0.so.0.8800.3-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib".
terminate called after throwing an instance of 'com::sun::star::container::NoSuchElementException'

Program received signal SIGABRT, Aborted.
0x00007ffff7a9eecc in __pthread_kill_implementation () from /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libc.so.6
(gdb) bt
#0  0x00007ffff7a9eecc in __pthread_kill_implementation ()
   from /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libc.so.6
#1  0x00007ffff7a4216e in raise () from /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libc.so.6
#2  0x00007ffff7a29350 in abort () from /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libc.so.6
#3  0x00007ffff76b2ca6 in __gnu_cxx::__verbose_terminate_handler() [clone .cold] ()
   from /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libstdc++.so.6
#4  0x00007ffff76c533a in __cxxabiv1::__terminate(void (*)()) ()
   from /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libstdc++.so.6
#5  0x00007ffff76b2830 in std::terminate() () from /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libstdc++.so.6
#6  0x00007ffff76c55d7 in __cxa_throw () from /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libstdc++.so.6
#7  0x00007fffeadc8da2 in configmgr::Access::getByHierarchicalName(rtl::OUString const&) [clone .cold] ()
   from /nix/store/094yiabyy901dlk6hi4blvk2ayvdblbb-libreoffice-26.2.5.2-wrapped/lib/libreoffice/program/../program/libconfigmgrlo.so
#8  0x00007fffeae1cf57 in non-virtual thunk to configmgr::read_write_access::(anonymous namespace)::Service::getByHierarchicalName(rtl::OUString const&) ()
   from /nix/store/094yiabyy901dlk6hi4blvk2ayvdblbb-libreoffice-26.2.5.2-wrapped/lib/libreoffice/program/../program/libconfigmgrlo.so
#9  0x00007ffff6cf31a3 in comphelper::detail::ConfigurationWrapper::getPropertyValue(std::basic_string_view<char16_t, std::char_traits<char16_t> >) const ()
   from /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/libcomphelper.so
#10 0x00007ffff7e41eb2 in desktop::Desktop::Init() ()
   from /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/libsofficeapp.so
#11 0x00007ffff2dfaa98 in InitVCL() ()
   from /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/libvcllo.so
#12 0x00007ffff2dfaef5 in ImplSVMain() ()
   from /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/libvcllo.so
#13 0x00007ffff7e6ea71 in soffice_main ()
   from /nix/store/a8fikizhvk64yhf6gglb50fki3szsccv-libreoffice-26.2.5.2/lib/libreoffice/program/libsofficeapp.so
#14 0x0000555555555082 in main ()
(
```
### Additional context

_No response_

### System metadata
```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0-cachyos, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`
```
### Notify maintainers

@teutat3s  @7c6f434c
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557751
