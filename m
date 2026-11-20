From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 18:35:27 +0000
Message-ID: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I recently updated, as I often do, my server, which does not support SSE4.2

rspamd started crashing in loop (and blocking mail reception)

Some debugging of the coredump (SIGILL) ended up being caused by SSE4.2 use in vectorscan.

### Steps to reproduce

1. Build vectorscan
2. Check that "objdump --disassemble=_ZL9checkModejPP16hs_compile_error ./result/lib/libhs.so.5 | grep popcnt" doesn’t return any result.

You may also deploy rspamd on a server without SSE4.2, but that is fairly specific.

### Minimal reproducer
```nix

```
### Expected behaviour

The code does not call popcnt before checked it is initially supported.

That is supposed to be the normal behavior of vectorscan. It should use simde to emulate such instruction.

### Screenshots

_No response_

### Relevant log output
```console

nov. 20 17:22:02 scrogne systemd[1]: Starting Rspamd Service...
nov. 20 17:22:04 scrogne systemd[1]: Started Rspamd Service.
nov. 20 17:22:04 scrogne rspamd[99315]: 2026-11-20 17:22:04 #99315(main) <4bc6fe>; main; main: rspamd 4.2.3 is loading configuration, build id: release
nov. 20 17:22:04 scrogne rspamd[99315]: <>; lua; lua_cfg_transform.lua:504: converted surbl rules to rbl rules
nov. 20 17:22:04 scrogne rspamd[99315]: <>; lua; lua_cfg_transform.lua:520: converted emails rules to rbl rules
nov. 20 17:22:04 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_config_maybe_disable_action: disable action reject; old priority: 0, new priority: 10
nov. 20 17:22:04 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_config_set_action_score: action add header has been already registered with priority 0, override it with new priority: 10, old threshold: nan, new threshold: 6.00
nov. 20 17:22:04 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_config_maybe_disable_action: disable action greylist; old priority: 0, new priority: 10
nov. 20 17:22:04 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_rcl_worker_handler: unknown worker attribute: type; worker type: controller
nov. 20 17:22:04 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_rcl_worker_handler: unknown worker attribute: type; worker type: rspamd_proxy
nov. 20 17:22:04 scrogne rspamd[99315]: <>; ; rspamd_regexp_library_init: pcre2 is compiled with JIT for x86 64bit (little endian + unaligned)
nov. 20 17:22:05 scrogne rspamd[99315]: <q8oux1>; cfg; rspamd_map_parse_backend: map '/etc/rspamd/local.d/maps.d/exe_clickbait.inc' is not found, but it can be loaded automatically later
nov. 20 17:22:05 scrogne rspamd[99315]: <q8oux1>; lua; misc.lua:131: url_suspect plugin is enabled, skipping old R_SUSPICIOUS_URL registration
nov. 20 17:22:05 scrogne rspamd[99315]: Stack trace (most recent call last):
nov. 20 17:22:05 scrogne rspamd[99315]: #23   Object "[0xffffffffffffffff]", at 0xffffffffffffffff, in
nov. 20 17:22:05 scrogne rspamd[99315]: #22   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/bin/rspamd", at 0x5586482709f4, in
nov. 20 17:22:05 scrogne rspamd[99315]: #21   Object "/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6", at 0x7db15082b4a7, in __libc_start_main
nov. 20 17:22:05 scrogne rspamd[99315]: #20   Object "/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6", at 0x7db15082b390, in
nov. 20 17:22:05 scrogne rspamd[99315]: #19   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/bin/rspamd", at 0x55864826fbd5, in
nov. 20 17:22:05 scrogne rspamd[99315]: #18   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/bin/rspamd", at 0x558648283f9e, in
nov. 20 17:22:05 scrogne rspamd[99315]: #17   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db15350113d, in rspamd_config_read
nov. 20 17:22:05 scrogne rspamd[99315]: #16   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db1534f8fe0, in rspamd_rcl_parse
nov. 20 17:22:05 scrogne rspamd[99315]: #15   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db1534f8a5b, in
nov. 20 17:22:05 scrogne rspamd[99315]: #14   Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db1534e9fc5, in
nov. 20 17:22:05 scrogne rspamd[99315]: #13   Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db153a4cc00, in lua_pcall
nov. 20 17:22:05 scrogne rspamd[99315]: #12   Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db1539e3da9, in
nov. 20 17:22:05 scrogne rspamd[99315]: #11   Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db153a4e69b, in
nov. 20 17:22:05 scrogne rspamd[99315]: #10   Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db1539e3da9, in
nov. 20 17:22:05 scrogne rspamd[99315]: #9    Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db153a4c745, in
nov. 20 17:22:05 scrogne rspamd[99315]: #8    Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db1539e3da9, in
nov. 20 17:22:05 scrogne rspamd[99315]: #7    Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db153a4c745, in
nov. 20 17:22:05 scrogne rspamd[99315]: #6    Object "/nix/store/228yp7ryh7idpy7p4yrvv3mbzbpdwl03-luajit-2.1.1791890110/lib/libluajit-5.1.so.2", at 0x7db1539e3da9, in
nov. 20 17:22:05 scrogne rspamd[99315]: #5    Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db15344107b, in
nov. 20 17:22:05 scrogne rspamd[99315]: #4    Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db1533cc119, in rspamd_multipattern_compile
nov. 20 17:22:05 scrogne rspamd[99315]: #3    Object "/nix/store/5ds9l5546mdy1f8zzp4hhvj2hwmmjzgz-rspamd-4.2.3/lib/rspamd/librspamd-server.so", at 0x7db1533cbc2b, in
nov. 20 17:22:05 scrogne rspamd[99315]: #2    Object "/nix/store/apxkm3s80p4xgcb9dy0fcjqbf3ldakrq-vectorscan-5.4.13/lib/libhs.so.5", at 0x7db15106a165, in hs_compile_multi
nov. 20 17:22:05 scrogne rspamd[99315]: #1    Object "/nix/store/apxkm3s80p4xgcb9dy0fcjqbf3ldakrq-vectorscan-5.4.13/lib/libhs.so.5", at 0x7db151068d31, in
nov. 20 17:22:05 scrogne rspamd[99315]: #0    Object "/nix/store/apxkm3s80p4xgcb9dy0fcjqbf3ldakrq-vectorscan-5.4.13/lib/libhs.so.5", at 0x7db151068969, in
nov. 20 17:22:05 scrogne rspamd[99315]: Instruction non permise (opérande illégal [0x7db151068969])
nov. 20 17:22:09 scrogne systemd-coredump[99320]: [🡕] Process 99315 (rspamd) of user 225 dumped core.
                                                  
                                                  Module libxml2.so.16 without build-id.
                                                  Module liblzma.so.5 without build-id.
                                                  Module libbz2.so.1 without build-id.
                                                  Module libacl.so.1 without build-id.
                                                  Module libicudata.so.78 without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Module libstdc++.so.6 without build-id.
                                                  Module libzstd.so.1 without build-id.
                                                  Module libxxhash.so.0 without build-id.
                                                  Module libatomic.so.1 without build-id.
                                                  Module libhs.so.5 without build-id.
                                                  Module libarchive.so.13 without build-id.
                                                  Module libz.so.1 without build-id.
                                                  Module libicui18n.so.78 without build-id.
                                                  Module libicuio.so.78 without build-id.
                                                  Module libicuuc.so.78 without build-id.
                                                  Module libpcre2-8.so.0 without build-id.
                                                  Module libluajit-5.1.so.2 without build-id.
                                                  Module librspamd-kann.so without build-id.
                                                  Module librspamd-ev.so without build-id.
                                                  Module librspamd-actrie.so without build-id.
                                                  Module librspamd-replxx.so without build-id.
                                                  Module libjemalloc.so.2 without build-id.
                                                  Module librspamd-server.so without build-id.
                                                  Module rspamd-4.2.3 without build-id.
                                                  Stack trace of thread 99315:
                                                  #0  0x00007db1508a18ac __pthread_kill_implementation (libc.so.6 + 0xa18ac)
                                                  #1  0x00007db1508428be raise (libc.so.6 + 0x428be)
                                                  #2  0x00007db153725914 _ZN8backward14SignalHandling11sig_handlerEiP9siginfo_tPv (librspamd-server.so + 0x525914)
                                                  #3  0x00007db1508429f0 __restore_rt (libc.so.6 + 0x429f0)
                                                  #4  0x00007db151068969 _ZL9checkModejPP16hs_compile_error (libhs.so.5 + 0x68969)
                                                  #5  0x00007db151068d32 _ZN3ue220hs_compile_multi_intEPKPKcPKjS5_PKPK11hs_expr_extjjPK16hs_platform_infoPP11hs_databasePP16hs_compile_errorRKNS_4GreyE (libhs.so.5 + 0x68d32)
                                                  #6  0x00007db15106a166 hs_compile_multi (libhs.so.5 + 0x6a166)
                                                  #7  0x00007db1533cbc2c rspamd_multipattern_compile_hs_sync (librspamd-server.so + 0x1cbc2c)
                                                  #8  0x00007db1533cc11a rspamd_multipattern_compile (librspamd-server.so + 0x1cc11a)
                                                  #9  0x00007db15344107c lua_trie_create (librspamd-server.so + 0x24107c)
                                                  #10 0x00007db1539e3daa n/a (libluajit-5.1.so.2 + 0xbdaa)
                                                  #11 0x00007db153a4c746 n/a (libluajit-5.1.so.2 + 0x74746)
                                                  #12 0x00007db1539e3daa n/a (libluajit-5.1.so.2 + 0xbdaa)
                                                  #13 0x00007db153a4c746 n/a (libluajit-5.1.so.2 + 0x74746)
                                                  #14 0x00007db1539e3daa n/a (libluajit-5.1.so.2 + 0xbdaa)
                                                  #15 0x00007db153a4e69c n/a (libluajit-5.1.so.2 + 0x7669c)
                                                  #16 0x00007db1539e3daa n/a (libluajit-5.1.so.2 + 0xbdaa)
                                                  #17 0x00007db153a4cc01 lua_pcall (libluajit-5.1.so.2 + 0x74c01)
                                                  #18 0x00007db1534e9fc6 _ZL22rspamd_rcl_lua_handlerP13memory_pool_sPK12ucl_object_sPKcPvP18rspamd_rcl_sectionPP7_GError (librspamd-server.so + 0x2e9fc6)
                                                  #19 0x00007db1534f8a5c _ZL26rspamd_rcl_process_sectionP13rspamd_configRK18rspamd_rcl_sectionPvPK12ucl_object_sP13memory_pool_sPP7_GError.isra.0 (librspamd-server.so + 0x2f8a5c)
                                                  #20 0x00007db1534f8fe1 rspamd_rcl_parse (librspamd-server.so + 0x2f8fe1)
                                                  #21 0x00007db15350113e rspamd_config_read (librspamd-server.so + 0x30113e)
                                                  #22 0x0000558648283f9f load_rspamd_config.constprop.0 (rspamd-4.2.3 + 0x23f9f)
                                                  #23 0x000055864826fbd6 main (rspamd-4.2.3 + 0xfbd6)
                                                  #24 0x00007db15082b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                                                  #25 0x00007db15082b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                                                  #26 0x00005586482709f5 _start (rspamd-4.2.3 + 0x109f5)
                                                  ELF object binary architecture: AMD x86-64
nov. 20 17:22:10 scrogne systemd[1]: rspamd.service: Main process exited, code=dumped, status=4/ILL
nov. 20 17:22:10 scrogne systemd[1]: rspamd.service: Failed with result 'core-dump'.
nov. 20 17:22:10 scrogne systemd[1]: rspamd.service: Consumed 1.993s CPU time over 8.407s wall clock time, 22.8M memory peak, 3.3M read from disk.
nov. 20 17:22:10 scrogne systemd[1]: rspamd.service: Scheduled restart job, restart counter is at 10.


```
### Additional context

I’ll try to fix that myself, but input on potential fix is welcome. I’m a but unsure on what is wrong. The config seems to correctly uses SIMDE, and the build log state that SIMDE is enabled for shared fat runtime.

### System metadata

Builder:

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261112.2074cc6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0ya4nbmac3fw13w4hmqyc41svdf7z352-source`

Target:

[root@scrogne:~]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.11 (Zokor), 26.11.20261120.86d2699`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@tnias @vlaci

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590951
