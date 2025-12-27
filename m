From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: valkey-9.0.1
Date: Sat, 27 Dec 2025 22:04:25 +0000
Message-ID: <474642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474642
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master`

### Steps to reproduce

`$ nix-build -A valkey`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=/nix/store/sw8rzhnj374f9ljqb2aq57rnsxy0rfm6-valkey-9.0.1 USE_SYSTEMD=yes BUILD_TLS=yes
cd src && make all
make[1]: Entering directory '/build/source/src'
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
    CC Makefile.dep
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
rm -rf valkey-server valkey-sentinel valkey-cli valkey-benchmark valkey-check-rdb valkey-check-aof valkey-unit-tests libvalkey.a unit/*.o unit/*.d lua/*.o lua/*.d trace/*.o trace/*.d *.o *.gcda *.gcno *.gcov val>
rm -f threads_mngr.d adlist.d vector.d quicklist.d ae.d anet.d dict.d hashtable.d kvstore.d server.d sds.d zmalloc.d lzf_c.d lzf_d.d pqsort.d zipmap.d sha1.d ziplist.d release.d memory_prefetch.d io_threads.d ne>
(cd ../deps && make distclean)
make[2]: Entering directory '/build/source/deps'
(cd libvalkey && make clean) > /dev/null || true
(cd linenoise && make clean) > /dev/null || true
(cd lua && make clean) > /dev/null || true
(cd jemalloc && [ -f Makefile ] && make distclean) > /dev/null || true
(cd hdr_histogram && make clean) > /dev/null || true
(cd fpconv && make clean) > /dev/null || true
(cd fast_float_c_interface && make clean) > /dev/null || true
(rm -f .make-*)
make[2]: Leaving directory '/build/source/deps'
(cd modules && make clean)
make[2]: Entering directory '/build/source/src/modules'
rm -rf *.xo *.so
make[2]: Leaving directory '/build/source/src/modules'
(cd ../tests/modules && make clean)
make[2]: Entering directory '/build/source/tests/modules'
rm -f commandfilter.so basics.so testrdb.so fork.so infotest.so propagate.so misc.so hooks.so blockonkeys.so blockonbackground.so scan.so datatype.so datatype2.so auth.so keyspace_events.so block_keyspace_notifi>
make[2]: Leaving directory '/build/source/tests/modules'
(rm -f .make-*)
echo STD=-pedantic -std=gnu11 >> .make-settings
echo WARN=-Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef >> .make-settings
echo OPT=-O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer >> .make-settings
echo PROG_SUFFIX= >> .make-settings
echo MALLOC=jemalloc >> .make-settings
echo BUILD_TLS=yes >> .make-settings
echo BUILD_RDMA= >> .make-settings
echo USE_SYSTEMD=yes >> .make-settings
echo USE_FAST_FLOAT=no >> .make-settings
echo CFLAGS= >> .make-settings
echo LDFLAGS= >> .make-settings
echo SERVER_CFLAGS= >> .make-settings
echo SERVER_LDFLAGS= >> .make-settings
echo PREV_FINAL_CFLAGS=-pedantic -std=gnu11 -Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer -g >
echo PREV_FINAL_LDFLAGS= -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer  -g -ggdb -rdynamic  >> .make-settings
(cd ../deps && make libvalkey linenoise lua hdr_histogram fpconv jemalloc)
make[2]: Entering directory '/build/source/deps'
(cd libvalkey && make clean) > /dev/null || true
(cd linenoise && make clean) > /dev/null || true
(cd lua && make clean) > /dev/null || true
(cd jemalloc && [ -f Makefile ] && make distclean) > /dev/null || true
(cd hdr_histogram && make clean) > /dev/null || true
(cd fpconv && make clean) > /dev/null || true
(cd fast_float_c_interface && make clean) > /dev/null || true
(rm -f .make-*)
(echo "" > .make-cflags)
(echo "" > .make-ldflags)
MAKE libvalkey
MAKE linenoise
cd libvalkey && make static SDS_INCLUDE_DIR=../../src/ DICT_INCLUDE_DIR=../../src/ USE_TLS=1
MAKE lua
MAKE hdr_histogram
cd linenoise && make
MAKE fpconv
cd lua/src && make all CFLAGS="-Wall -DLUA_ANSI -DENABLE_CJSON_GLOBAL -DLUA_USE_MKSTEMP  -O2 " MYLDFLAGS="" AR="ar rc"
MAKE jemalloc
cd hdr_histogram && make
cd fpconv && make
cd jemalloc && ./configure --disable-cxx --with-version=5.3.0-0-g0 --with-lg-quantum=3 --disable-cache-oblivious --with-jemalloc-prefix=je_ CFLAGS="" LDFLAGS=""
...skipping...
    (procedure "randpath" line 3)
    invoked from within
"randpath {{*}$r sadd $k $v}  {{*}$r srem $k $v}  {
                            set otherset [findKeyWithType {*}$r set]
                            if..."
    (procedure "createComplexDataset" line 60)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
[ok]: Interactive CLI: Subscribed mode (966 ms)
[exception]: Executing test client: I/O error reading reply.
I/O error reading reply
    while executing
"$rd_master setrange key:0 0 [string repeat A $payload_len]"
    ("uplevel" body line 53)
    invoked from within
"uplevel 1 $code"
    (procedure "test" line 62)
    invoked from within
"test "$test_name" {
            set slave [srv 0 client]
            set slave_host [srv 0 host]
            set slave_port [srv 0 port]
            s..."
    ("uplevel" body line 3)
    invoked from within
"uplevel 1 $code "
    (procedure "start_server" line 2)
    invoked from within
"start_server {} {
        set slave_pid [s process_id]
        test "$test_name" {
            set slave [srv 0 client]
            set slave_host [sr..."
    ("uplevel" body line 2)
    invoked from within
"uplevel 1 $code "
    (procedure "start_server" line 2)
    invoked from within
"start_server {tags {"maxmemory external:skip"}} {
        start_server {} {
        set slave_pid [s process_id]
        test "$test_name" {
         ..."
    (procedure "test_slave_buffers" line 2)
    invoked from within
"test_slave_buffers {slave buffer are counted correctly} 1000000 10 0 1"
    (file "tests/unit/maxmemory.tcl" line 392)
    invoked from within
"source $path"
    (procedure "execute_test_file" line 4)
    invoked from within
"execute_test_file $data"
    (procedure "test_client_main" line 10)
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9afl4pd6g9lmqaq9yr8jf0ab87c0f02i-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hwv0d1ih5dqshg6m3drihbgiqvd76y4r-use_system_jemalloc.patch
patching file src/Makefile
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 291 with fuzz 1 (offset 62 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./deps/jemalloc/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./deps/jemalloc/build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=/nix/store/sw8rzhnj374f9ljqb2aq57rnsxy0rfm6-valkey-9.0.1 USE_SYSTEMD=yes BUILD_TLS=yes
cd src && make all
make[1]: Entering directory '/build/source/src'
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
    CC Makefile.dep
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
rm -rf valkey-server valkey-sentinel valkey-cli valkey-benchmark valkey-check-rdb valkey-check-aof valkey-unit-tests libvalkey.a unit/*.o unit/*.d lua/*.o lua/*.d trace/*.o trace/*.d *.o *.gcda *.gcno *.gcov val>
rm -f threads_mngr.d adlist.d vector.d quicklist.d ae.d anet.d dict.d hashtable.d kvstore.d server.d sds.d zmalloc.d lzf_c.d lzf_d.d pqsort.d zipmap.d sha1.d ziplist.d release.d memory_prefetch.d io_threads.d ne>
(cd ../deps && make distclean)
make[2]: Entering directory '/build/source/deps'
(cd libvalkey && make clean) > /dev/null || true
(cd linenoise && make clean) > /dev/null || true
(cd lua && make clean) > /dev/null || true
(cd jemalloc && [ -f Makefile ] && make distclean) > /dev/null || true
(cd hdr_histogram && make clean) > /dev/null || true
(cd fpconv && make clean) > /dev/null || true
(cd fast_float_c_interface && make clean) > /dev/null || true
(rm -f .make-*)
make[2]: Leaving directory '/build/source/deps'
(cd modules && make clean)
make[2]: Entering directory '/build/source/src/modules'
rm -rf *.xo *.so
make[2]: Leaving directory '/build/source/src/modules'
(cd ../tests/modules && make clean)
make[2]: Entering directory '/build/source/tests/modules'
rm -f commandfilter.so basics.so testrdb.so fork.so infotest.so propagate.so misc.so hooks.so blockonkeys.so blockonbackground.so scan.so datatype.so datatype2.so auth.so keyspace_events.so block_keyspace_notifi>
make[2]: Leaving directory '/build/source/tests/modules'
(rm -f .make-*)
echo STD=-pedantic -std=gnu11 >> .make-settings
echo WARN=-Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef >> .make-settings
echo OPT=-O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer >> .make-settings
echo PROG_SUFFIX= >> .make-settings
echo MALLOC=jemalloc >> .make-settings
echo BUILD_TLS=yes >> .make-settings
echo BUILD_RDMA= >> .make-settings
echo USE_SYSTEMD=yes >> .make-settings
echo USE_FAST_FLOAT=no >> .make-settings
echo CFLAGS= >> .make-settings
echo LDFLAGS= >> .make-settings
echo SERVER_CFLAGS= >> .make-settings
echo SERVER_LDFLAGS= >> .make-settings
echo PREV_FINAL_CFLAGS=-pedantic -std=gnu11 -Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer -g >
echo PREV_FINAL_LDFLAGS= -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer  -g -ggdb -rdynamic  >> .make-settings
(cd ../deps && make libvalkey linenoise lua hdr_histogram fpconv jemalloc)
make[2]: Entering directory '/build/source/deps'
[yiyu@galago:~/.config/flake (master)]$ nix log /nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv > log
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv^*'
[yiyu@galago:~/.config/flake (master)]$ nix log /nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv | wl-copy
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv^*'
[yiyu@galago:~/.config/flake (master)]$ nix log /nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/91zpp3pg9js2binhs3za3c5vcmq588ij-valkey-9.0.1.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9afl4pd6g9lmqaq9yr8jf0ab87c0f02i-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/hwv0d1ih5dqshg6m3drihbgiqvd76y4r-use_system_jemalloc.patch
patching file src/Makefile
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 291 with fuzz 1 (offset 62 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./deps/jemalloc/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./deps/jemalloc/build-aux/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=/nix/store/sw8rzhnj374f9ljqb2aq57rnsxy0rfm6-valkey-9.0.1 USE_SYSTEMD=yes BUILD_TLS=yes
cd src && make all
make[1]: Entering directory '/build/source/src'
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
    CC Makefile.dep
which: no python3 in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/b>
which: no python in (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin:/nix/store/rwj0jbi98wrrg4c4k8a5s63cp8r7s8a9-which-2.23/bin:/nix/store/biz055ybc5x1vxar1dqlrjsw7w9axgc2-tcl-8.6.16/bi>
rm -rf valkey-server valkey-sentinel valkey-cli valkey-benchmark valkey-check-rdb valkey-check-aof valkey-unit-tests libvalkey.a unit/*.o unit/*.d lua/*.o lua/*.d trace/*.o trace/*.d *.o *.gcda *.gcno *.gcov val>
rm -f threads_mngr.d adlist.d vector.d quicklist.d ae.d anet.d dict.d hashtable.d kvstore.d server.d sds.d zmalloc.d lzf_c.d lzf_d.d pqsort.d zipmap.d sha1.d ziplist.d release.d memory_prefetch.d io_threads.d ne>
(cd ../deps && make distclean)
make[2]: Entering directory '/build/source/deps'
(cd libvalkey && make clean) > /dev/null || true
(cd linenoise && make clean) > /dev/null || true
(cd lua && make clean) > /dev/null || true
(cd jemalloc && [ -f Makefile ] && make distclean) > /dev/null || true
(cd hdr_histogram && make clean) > /dev/null || true
(cd fpconv && make clean) > /dev/null || true
(cd fast_float_c_interface && make clean) > /dev/null || true
(rm -f .make-*)
make[2]: Leaving directory '/build/source/deps'
(cd modules && make clean)
make[2]: Entering directory '/build/source/src/modules'
rm -rf *.xo *.so
make[2]: Leaving directory '/build/source/src/modules'
(cd ../tests/modules && make clean)
make[2]: Entering directory '/build/source/tests/modules'
rm -f commandfilter.so basics.so testrdb.so fork.so infotest.so propagate.so misc.so hooks.so blockonkeys.so blockonbackground.so scan.so datatype.so datatype2.so auth.so keyspace_events.so block_keyspace_notifi>
make[2]: Leaving directory '/build/source/tests/modules'
(rm -f .make-*)
echo STD=-pedantic -std=gnu11 >> .make-settings
echo WARN=-Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef >> .make-settings
echo OPT=-O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer >> .make-settings
echo PROG_SUFFIX= >> .make-settings
echo MALLOC=jemalloc >> .make-settings
echo BUILD_TLS=yes >> .make-settings
echo BUILD_RDMA= >> .make-settings
echo USE_SYSTEMD=yes >> .make-settings
echo USE_FAST_FLOAT=no >> .make-settings
echo CFLAGS= >> .make-settings
echo LDFLAGS= >> .make-settings
echo SERVER_CFLAGS= >> .make-settings
echo SERVER_LDFLAGS= >> .make-settings
echo PREV_FINAL_CFLAGS=-pedantic -std=gnu11 -Wall -W -Wno-missing-field-initializers -Werror=deprecated-declarations -Wstrict-prototypes -Werror=undef -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer -g >
echo PREV_FINAL_LDFLAGS= -O3 -flto=auto -ffat-lto-objects -fno-omit-frame-pointer  -g -ggdb -rdynamic  >> .make-settings
(cd ../deps && make libvalkey linenoise lua hdr_histogram fpconv jemalloc)
make[2]: Entering directory '/build/source/deps'
(cd libvalkey && make clean) > /dev/null || true
...skipping...
Killing still running Valkey server 50404
Killing still running Valkey server 51046
Killing still running Valkey server 51101
Killing still running Valkey server 51117
I/O error reading reply
    while executing
"{*}$r del $k"
    ("uplevel" body line 2)
    invoked from within
"uplevel 1 [lindex $args $path]"
    (procedure "randpath" line 3)
    invoked from within
"randpath {
                {*}$r set $k $v
            } {
                {*}$r lpush $k $v
            } {
                {*}$r sadd $k $v
        ..."
    (procedure "createComplexDataset" line 36)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
I/O error reading reply
    while executing
"{*}$r type $k"
    (procedure "createComplexDataset" line 33)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
I/O error reading reply
    while executing
"{*}$r lpush $k $v"
    ("uplevel" body line 2)
    invoked from within
"uplevel 1 [lindex $args $path]"
    (procedure "randpath" line 3)
    invoked from within
"randpath {
                {*}$r set $k $v
            } {
                {*}$r lpush $k $v
            } {
                {*}$r sadd $k $v
        ..."
    (procedure "createComplexDataset" line 36)
    invoked from within
"createComplexDataset $r $ops"
    (procedure "bg_complex_data" line 5)
    invoked from within
"bg_complex_data [lindex $argv 0] [lindex $argv 1] [lindex $argv 2] [lindex $argv 3] [lindex $argv 4]"
    (file "tests/helpers/bg_complex_data.tcl" line 13)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251227.088b069`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/isqgmsmddr7790hl6db4dhmgpl41wph6-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474642
