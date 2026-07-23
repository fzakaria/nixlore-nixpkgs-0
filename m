From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtkwave: strcpy bounds checking failure
Date: Thu, 23 Jul 2026 19:42:42 +0000
Message-ID: <544994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544994
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

A FST waveform causes a bounds-checking failure on both x86_64-linux (tested by @mole99) and aarch64-darwin.

### Steps to reproduce

Attempt to load the fst file included in this directory:

[heichips26_digital_project_tb.tgz](https://github.com/user-attachments/files/30320233/heichips26_digital_project_tb.tgz)

(just `nix run nixpkgs#gtkwave -- <path to file>`)

### Expected behaviour

No crash. Incidentally, the flatpak version 3.1.127 succeeds.

### Screenshots

_No response_

### Relevant log output
```console
GTKWave Analyzer v3.3.127 (w)1999-2026 BSI

FSTLOAD | Processing 23 facs.
zsh: trace trap  nix run nixpkgs#gtkwave -- ~/Downloads/heichips26_digital_project_tb.fst
```
### Additional context

A workaround appears to be disabling libjudy (by replacing `--enable-judy` with `--disable-judy` in `configureFlags`) causes it to load the file just fine on macOS and Linux. We did that in our overlay, but I understand nixpkgs has higher standards.

Here are the debugger stack traces when building with CFLAGS='-O0 -g':

macOS lldb stack trace
```
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BREAKPOINT (code=1, subcode=0x189cace0c)
  * frame #0: 0x0000000189cace0c libsystem_c.dylib`__chk_fail_overflow + 24
    frame #1: 0x0000000189c41e20 libsystem_c.dylib`__strcpy_chk + 108
    frame #2: 0x00000001009419e4 libJudy.1.dylib`JudySLIns + 800
    frame #3: 0x00000001000d6e60 gtkwave`add_to_comp_name_table(s="heichips26_digital_project", slen=26) at tree_component.c:64:11
    frame #4: 0x00000001000cca30 gtkwave`allocate_and_decorate_module_tree_node(ttype='\n', scopename="dut_heichips26_digital_project", compname="heichips26_digital_project", scopename_len=30, compname_len=26, t_stem=3, t_istem=3) at tree.c:153:11
    frame #5: 0x0000000100027278 gtkwave`extractNextVar(xc=0x0000000a51c00000, msb=0x000000016fde1140, lsb=0x000000016fde113c, nam=0x000000016fde1130, namlen=0x000000016fde1128, nnam_max=0x000000016fde112c) at fst.c:200:4
    frame #6: 0x0000000100024ebc gtkwave`fst_main(fname="/Users/donn/Downloads/heichips26_digital_project_tb.fst", skip_start=0x0000000000000000, skip_end=0x0000000000000000) at fst.c:737:6
    frame #7: 0x000000010005ed44 gtkwave`main_2(opt_vcd=0, argc=2, argv=0x000000016fdf2278) at main.c:1775:2
    frame #8: 0x000000010005c0dc gtkwave`main(argc=2, argv=0x000000016fdf2278) at main.c:654:8
    frame #9: 0x00000001899e7e00 dyld`start + 6992
```
Debian gdb stacktrace
```
*** buffer overflow detected ***: terminated

Thread 1 "gtkwave" received signal SIGABRT, Aborted.
0x00007ffff649fdcc in __pthread_kill_implementation () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
(gdb) bt
#0  0x00007ffff649fdcc in __pthread_kill_implementation () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#1  0x00007ffff644265e in raise () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#2  0x00007ffff6429350 in abort () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#3  0x00007ffff642a3c8 in __libc_message_impl.cold () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#4  0x00007ffff6531b79 in __fortify_fail () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#5  0x00007ffff6531444 in __chk_fail () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#6  0x00007ffff6533193 in __strcpy_chk () from /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/libc.so.6
#7  0x00007ffff72db80c in JudySLIns () from /nix/store/py0c4fgkza9dam8ky1ydm7ar8vgxg4y6-judy-1.0.5/lib/libJudy.so.1
#8  0x0000555555653219 in add_to_comp_name_table (s=0x555555a42316 "heichips26_digital_project", slen=26) at tree_component.c:64
#9  0x0000555555648a5d in allocate_and_decorate_module_tree_node (ttype=10 '\n', scopename=0x555555a42115 "dut_heichips26_digital_project", compname=0x555555a42316 "heichips26_digital_project", scopename_len=30, 
    compname_len=26, t_stem=3, t_istem=3) at tree.c:153
#10 0x00005555555b3d8a in extractNextVar (xc=0x555555a41e80, msb=0x7ffffffe567c, lsb=0x7ffffffe5680, nam=0x7ffffffe56d0, namlen=0x7ffffffe5688, nnam_max=0x7ffffffe5684) at fst.c:202
#11 0x00005555555b5853 in fst_main (fname=0x5555557f6360 "/home/leo/heichips26_digital_project_tb.fst", skip_start=0x0, skip_end=0x0) at fst.c:739
#12 0x00005555555ec981 in main_2 (opt_vcd=0, argc=2, argv=0x7fffffff5c18) at main.c:1777
#13 0x00005555555e8e99 in main (argc=2, argv=0x7fffffff5c18) at main.c:654
```
### System metadata

macOS

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/donn/.config/nix/nix.conf:/Users/donn/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

---
Linux

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.95+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.0`
 - nixpkgs: `/nix/store/w0d0sydj6sbcyp1l36ya9wbjh0j56c3j-source`

### Notify maintainers

@thoughtpolice
@jiegec
@jleightcap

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544994
