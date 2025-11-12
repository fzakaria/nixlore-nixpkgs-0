From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udpspeeder: crashes at launch
Date: Wed, 12 Nov 2025 06:27:34 +0000
Message-ID: <460858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460858
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It crashes when I run it

### Steps to reproduce

sudo -u xray_tproxy sh -c 'source /run/udp2raw/.env && /nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2 -c -l 0.0.0.0:7443 -r 127.0.0.1:6443 -k "fakepwd" -f2:1,150:50 --timeout 10 -i 10 --mode 0 --log-level 5'

I ran it as the user I normally use

### Expected behaviour

It should run

### Screenshots

_No response_

### Relevant log output
```console
[2025-11-12 14:18:03][INFO]argc=17 /nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2 -c -l 0.0.0.0:7443 -r 127.0.0.1:6443 -k fakepwd -f2:1,150:50 --timeout 10 -i 10 --mode 0 --log-level 5 
[2025-11-12 14:18:03][INFO]parsing address: 0.0.0.0:7443
[2025-11-12 14:18:03][INFO]its an ipv4 adress
[2025-11-12 14:18:03][INFO]ip_address is {0.0.0.0}, port is {7443}
[2025-11-12 14:18:03][INFO]parsing address: 127.0.0.1:6443
[2025-11-12 14:18:03][INFO]its an ipv4 adress
[2025-11-12 14:18:03][INFO]ip_address is {127.0.0.1}, port is {6443}
[2025-11-12 14:18:03][DEBUG]key=fakepwd
[2025-11-12 14:18:03][INFO]jitter_min=0 jitter_max=0 output_interval_min=10 output_interval_max=10 fec_timeout=10 fec_mtu=1250 fec_queue_len=200 fec_mode=0
[2025-11-12 14:18:03][INFO]fec_str=2:1,150:50
[2025-11-12 14:18:03][INFO]fec_inner_parameter=1:1,2:1,3:2,4:2,5:2,6:3,7:3,8:3,9:4,10:4,11:4,12:5,13:5,14:5,15:6,16:6,17:6,18:7,19:7,20:7,21:8,22:8,23:8,24:9,25:9,26:9,27:10,28:10,29:10,30:11,31:11,32:11,33:12,34:12,35:12,36:13,37:13,38:13,39:14,40:14,41:14,42:15,43:15,44:15,45:16,46:16,47:16,48:17,49:17,50:17,51:18,52:18,53:18,54:19,55:19,56:19,57:20,58:20,59:20,60:21,61:21,62:21,63:22,64:22,65:22,66:23,67:23,68:23,69:24,70:24,71:24,72:25,73:25,74:25,75:26,76:26,77:26,78:27,79:27,80:27,81:28,82:28,83:28,84:29,85:29,86:29,87:30,88:30,89:30,90:31,91:31,92:31,93:32,94:32,95:32,96:33,97:33,98:33,99:34,100:34,101:34,102:35,103:35,104:35,105:36,106:36,107:36,108:37,109:37,110:37,111:38,112:38,113:38,114:39,115:39,116:39,117:40,118:40,119:40,120:41,121:41,122:41,123:42,124:42,125:42,126:43,127:43,128:43,129:44,130:44,131:44,132:45,133:45,134:45,135:46,136:46,137:46,138:47,139:47,140:47,141:48,142:48,143:48,144:49,145:49,146:49,147:50,148:50,149:50,150:50
[2025-11-12 14:18:03][DEBUG]local_listen_fd=5
[2025-11-12 14:18:03][DEBUG]remote_fd64=4294967395
[2025-11-12 14:18:03][INFO]now listening at 0.0.0.0:7443
=================================================================
==83162==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7f238fe025dc at pc 0x5654a7bb2555 bp 0x7ffd72ca2a10 sp 0x7ffd72ca2a08
READ of size 1 at 0x7f238fe025dc thread T0
    #0 0x5654a7bb2554 in sdbm(unsigned char*, int) (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x290554)
    #1 0x5654a7ca5ccd in std::__detail::_Map_base<address_t, std::pair<address_t const, unsigned int>, std::allocator<std::pair<address_t const, unsigned int> >, std::__detail::_Select1st, std::equal_to<address_t>, std::hash<address_t>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](address_t const&) (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x383ccd)
    #2 0x5654a7c8cc76 in data_from_local_or_fec_timeout(conn_info_t&, int) (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x36ac76)
    #3 0x5654a7cd3b88 in ev_invoke_pending (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x3b1b88)
    #4 0x5654a7cf3a5c in ev_run (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x3d1a5c)
    #5 0x5654a7c97892 in tunnel_client_event_loop() (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x375892)
    #6 0x5654a7ba8d95 in main (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x286d95)
    #7 0x7f239162a4d7 in __libc_start_call_main (/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6+0x2a4d7) (BuildId: ddfbd887b260c8e11f2809a82cdb260de9dd3aa5)
    #8 0x7f239162a59a in __libc_start_main_alias_1 (/nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6+0x2a59a) (BuildId: ddfbd887b260c8e11f2809a82cdb260de9dd3aa5)
    #9 0x5654a7bac524 in _start (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x28a524)

Address 0x7f238fe025dc is located in stack of thread T0 at offset 1500 in frame
    #0 0x5654a7c8b3df in data_from_local_or_fec_timeout(conn_info_t&, int) (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x3693df)

  This frame has 49 object(s):
    [48, 49) '<unknown>'
    [64, 65) '<unknown>'
    [80, 81) '<unknown>'
    [96, 97) '<unknown>'
    [112, 116) 'out_n' (line 11)
    [128, 132) 'udp_new_addr_len' (line 46)
    [144, 148) 'new_len' (line 82)
    [160, 164) 'conv'
    [176, 180) 'conv' (line 3)
    [192, 196) 'key' (line 3)
    [208, 212) 'key' (line 3)
    [224, 232) 'out_arr' (line 12)
    [256, 264) 'out_len' (line 13)
    [288, 296) 'out_delay' (line 14)
    [320, 328) 'new_data' (line 81)
    [352, 360) '<unknown>'
    [384, 392) '<unknown>'
    [416, 424) '<unknown>'
    [448, 456) '<unknown>'
    [480, 488) '<unknown>'
    [512, 520) '<unknown>'
    [544, 552) '<unknown>'
    [576, 584) '<unknown>'
    [608, 616) '<unknown>'
    [640, 648) '<unknown>'
    [672, 680) '<unknown>'
    [704, 712) '<unknown>'
    [736, 744) '<unknown>'
    [768, 776) '<unknown>'
    [800, 808) '<unknown>'
    [832, 840) 'it'
    [864, 872) '<unknown>'
    [896, 904) '<unknown>'
    [928, 936) '<unknown>'
    [960, 968) '__position' (line 3)
    [992, 1000) '__ret'
    [1024, 1032) '<unknown>'
    [1056, 1064) '<unknown>'
    [1088, 1104) 'tmp'
    [1120, 1136) '__guard'
    [1152, 1168) 'tmp'
    [1184, 1200) '__guard'
    [1216, 1244) 'addr' (line 9)
    [1280, 1308) 'udp_new_addr_in' (line 45)
    [1344, 1372) 'data' (line 3)
    [1408, 1436) 'data' (line 3)
    [1472, 1500) 'data' (line 3) <== Memory access at offset 1500 overflows this variable
    [1536, 1592) 'dest' (line 15)
    [1632, 5432) 'data' (line 7)
HINT: this may be a false positive if your program uses some custom stack unwind mechanism, swapcontext or vfork
      (longjmp and C++ exceptions *are* supported)
SUMMARY: AddressSanitizer: stack-buffer-overflow (/nix/store/a0n0v7fciw7amjy4ksxa6f4c3kfdfsis-udpspeeder-20230206.0/bin/speederv2+0x290554) in sdbm(unsigned char*, int)
Shadow bytes around the buggy address:
  0x7f238fe02300: 00 f2 f2 f2 00 f2 f2 f2 00 f2 f2 f2 00 f2 f2 f2
  0x7f238fe02380: 00 f2 f2 f2 00 f2 f2 f2 00 f2 f2 f2 00 f2 f2 f2
  0x7f238fe02400: 00 f2 f2 f2 00 f2 f2 f2 00 00 f2 f2 00 00 f2 f2
  0x7f238fe02480: 00 00 f2 f2 00 00 f2 f2 00 00 00 04 f2 f2 f2 f2
  0x7f238fe02500: 00 00 00 04 f2 f2 f2 f2 00 00 00 04 f2 f2 f2 f2
=>0x7f238fe02580: 00 00 00 04 f2 f2 f2 f2 00 00 00[04]f2 f2 f2 f2
  0x7f238fe02600: 00 00 00 00 00 00 00 f2 f2 f2 f2 f2 00 00 00 00
  0x7f238fe02680: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x7f238fe02700: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x7f238fe02780: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x7f238fe02800: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
Shadow byte legend (one shadow byte represents 8 application bytes):
  Addressable:           00
  Partially addressable: 01 02 03 04 05 06 07 
  Heap left redzone:       fa
  Freed heap region:       fd
  Stack left redzone:      f1
  Stack mid redzone:       f2
  Stack right redzone:     f3
  Stack after return:      f5
  Stack use after scope:   f8
  Global redzone:          f9
  Global init order:       f6
  Poisoned by user:        f7
  Container overflow:      fc
  Array cookie:            ac
  Intra object redzone:    bb
  ASan internal:           fe
  Left alloca redzone:     ca
  Right alloca redzone:    cb
==83162==ABORTING
```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/jsj1sql9id9c10sxmg7rvq3pj0f1l19b-stdenv-linux
copying path '/nix/store/jsj1sql9id9c10sxmg7rvq3pj0f1l19b-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@Bot-wxt1221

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460858
