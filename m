From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Thu, 12 Nov 2026 00:10:53 +0000
Message-ID: <586406.c6810391276@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6810391276
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to find the output of the failing tests on one machine (via `nix log`):
```
FAIL: test/root/permissions
===========================

Possible precedence issue with control flow operator (exit) at ./test/run line 147.
[12] $ require_root -- ok
[18] $ umask 022 -- ok
[19] $ mkdir d -- ok
[20] $ cd d -- ok
[21] $ umask 027 -- ok
[22] $ touch f -- ok
[23] $ ls -l f | awk -- '{ print $1, $3, $4 }' | sed 's/\.//g' -- ok
[30] $ echo root > f -- ok
[32] $ su daemon -- ok
[33] $ echo daemon >> f -- ok
[36] $ su -- ok
[42] $ chown bin:bin f -- ok
[43] $ ls -l f | awk -- '{ print $1, $3, $4 }' | sed 's/\.//g' -- ok
[45] $ su bin -- ok
[46] $ echo bin >> f -- ok
[52] $ su daemon -- ok
[53] $ cat f -- ok
[57] $ echo daemon >> f -- ok
[64] $ su bin -- ok
[65] $ setfacl -m u:daemon:rw f -- failed
/nix/store/4yvad5vdcg9c931bnpd87hcg5is0v2qn-binutils-patchelfed-ld-2.46/bin/ld.bfd: cannot open output file /tmp/acl-2.4.0/.libs/5771-lt-setfacl: Permission denied != ~
collect2: error: ld returned 1 exit status != ~
[66] $ getfacl --omit-header f -- failed
user::rw-                             == user::rw-
group::r--                            != user:daemon:rw-
other::---                            != group::r--
                                      != mask::rw-
~                                     != other::---
~                                     != 
[77] $ su daemon -- ok
[78] $ echo daemon >> f -- failed
f: Permission denied                  != ~
[79] $ cat f -- failed
root                                  == root
bin                                   == bin
~                                     != daemon
[88] $ su bin -- ok
[89] $ chmod g-w f -- ok
[90] $ getfacl --omit-header f -- failed
user::rw-                             == user::rw-
group::r--                            != user:daemon:rw-	#effective:r--
other::---                            != group::r--
                                      != mask::r--
~                                     != other::---
~                                     != 
[98] $ su daemon -- ok
[99] $ echo daemon >> f -- ok
[108] $ su bin -- ok
[109] $ setfacl -m u:daemon:r,g:daemon:rw-,o::rw- f -- ok
[111] $ su daemon -- ok
[112] $ echo daemon >> f -- ok
[119] $ su bin -- ok
[120] $ setfacl -x u:daemon f -- ok
[122] $ su daemon -- ok
[123] $ echo daemon2 >> f -- ok
[124] $ cat f -- failed
root                                  == root
bin                                   == bin
daemon2                               != daemon
~                                     != daemon2
[134] $ su bin -- ok
[135] $ setfacl -m g:daemon:r f -- ok
[137] $ su daemon -- ok
[138] $ echo daemon3 >> f -- ok
[145] $ su bin -- ok
[146] $ setfacl -x g:daemon f -- ok
[148] $ su daemon -- ok
[149] $ echo daemon4 >> f -- ok
[156] $ su -- ok
[157] $ chgrp root f -- ok
[159] $ su daemon -- ok
[160] $ echo daemon5 >> f -- ok
[161] $ cat f -- failed
root                                  == root
bin                                   == bin
daemon2                               != daemon
daemon5                               != daemon2
~                                     != daemon5
[172] $ su -- ok
[173] $ setfacl -m g:bin:r,g:daemon:w f -- ok
[175] $ su daemon -- ok
[176] $ : < f -- ok
[177] $ : > f -- ok
[178] $ : <> f -- ok
[186] $ su -- ok
[187] $ mkdir -m 750 e -- ok
[188] $ touch e/h -- ok
[190] $ su bin -- ok
[191] $ shopt -s nullglob ; echo e/* -- ok
[194] $ echo i > e/i -- ok
[197] $ su -- ok
[198] $ setfacl -m u:bin:rx e -- ok
[200] $ su bin -- ok
[201] $ echo e/* -- ok
[203] $ echo i > e/i -- ok
[206] $ su -- ok
[207] $ setfacl -m u:bin:rwx e -- ok
[209] $ su bin -- ok
[210] $ echo i > e/i -- ok
[215] $ su -- ok
[216] $ touch g -- ok
[217] $ ln -s g l -- ok
[218] $ setfacl -m u:bin:rw l -- ok
[219] $ ls -l g | awk -- '{ print $1, $3, $4 }' -- ok
[229] $ mknod -m 0660 hdt b 91 64 -- ok
[230] $ mknod -m 0660 null c 1 3 -- ok
[231] $ mkfifo -m 0660 fifo -- ok
[233] $ su bin -- ok
[234] $ : < hdt -- ok
[236] $ : < null -- ok
[238] $ : < fifo -- ok
[241] $ su -- ok
[242] $ setfacl -m u:bin:rw hdt null fifo -- ok
[244] $ su bin -- ok
[245] $ : < hdt -- ok
[247] $ : < null -- ok
[248] $ ( echo blah > fifo & ) ; cat fifo -- ok
[256] $ su -- ok
[257] $ mkdir -m 600 x -- ok
[258] $ chown daemon:daemon x -- ok
[259] $ echo j > x/j -- ok
[260] $ ls -l x/j | awk -- '{ print $1, $3, $4 }' | sed 's/\.//g' -- ok
[263] $ setfacl -m u:daemon:r x -- ok
[265] $ ls -l x/j | awk -- '{ print $1, $3, $4 }' | sed 's/\.//g' -- ok
[269] $ echo k > x/k -- ok
[272] $ chmod 750 x -- ok
[277] $ su -- ok
[278] $ cd .. -- ok
[279] $ rm -rf d -- ok
102 commands (95 passed, 7 failed)
FAIL test/root/permissions.run (exit status: 7)
```
```
FAIL: test/root/setfacl
=======================

Possible precedence issue with control flow operator (exit) at ./test/run line 147.
[5] $ require_root -- ok
[7] $ mkdir d -- ok
[8] $ chown bin:bin d -- ok
[9] $ cd d -- ok
[11] $ su bin -- ok
[12] $ sg bin -- [(1,0)(1 1,1 1)]ok
[13] $ umask 027 -- ok
[14] $ touch g -- ok
[15] $ ls -dl g | awk '{print $1}' | sed 's/\.//g' -- ok
[18] $ setfacl -m m:- g -- failed
/nix/store/4yvad5vdcg9c931bnpd87hcg5is0v2qn-binutils-patchelfed-ld-2.46/bin/ld.bfd: cannot open output file /tmp/acl-2.4.0/.libs/5621-lt-setfacl: Permission denied != ~
collect2: error: ld returned 1 exit status != ~
[19] $ ls -dl g | awk '{print $1}' -- failed
-rw-r-----                            != -rw-------+
[22] $ getfacl g -- failed
# file: g                             == # file: g
# owner: bin                          == # owner: bin
# group: bin                          == # group: bin
user::rw-                             == user::rw-
group::r--                            != group::r--	#effective:---
other::---                            != mask::---
                                      != other::---
~                                     != 
[32] $ setfacl -x m g -- ok
[33] $ getfacl g -- ok
[42] $ setfacl -m u:daemon:rw g -- ok
[43] $ getfacl g -- ok
[54] $ setfacl -m u::rwx,g::r-x,o:- g -- ok
[55] $ getfacl g -- ok
[66] $ setfacl -m u::rwx,g::r-x,o:-,m:- g -- ok
[67] $ getfacl g -- ok
[78] $ setfacl -m u::rwx,g::r-x,o:-,u:root:-,m:- g -- ok
[79] $ getfacl g -- ok
[91] $ setfacl -m u::rwx,g::r-x,o:-,u:root:-,m:- g -- ok
[92] $ getfacl g -- ok
[104] $ setfacl -m u::rwx,g::r-x,o:-,u:root:- g -- ok
[105] $ getfacl g -- ok
[117] $ setfacl --test -x u: g -- ok
[120] $ setfacl --test -x u:x -- ok
[123] $ setfacl -m d:u:root:rwx g -- ok
[126] $ setfacl -x m g -- ok
[133] $ mkdir d -- ok
[134] $ setfacl --test -m u::rwx,u:bin:rwx,g::r-x,o::--- d -- ok
[137] $ setfacl --test -m u::rwx,u:bin:rwx,g::r-x,m::---,o::--- d -- ok
[140] $ setfacl --test -d -m u::rwx,u:bin:rwx,g::r-x,o::--- d -- ok
[143] $ setfacl --test -d -m u::rwx,u:bin:rwx,g::r-x,m::---,o::--- d -- ok
[146] $ su -- ok
[147] $ cd .. -- ok
[148] $ rm -r d -- ok
38 commands (35 passed, 3 failed)
FAIL test/root/setfacl.run (exit status: 3)
```
