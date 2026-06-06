From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libtpms
Date: Sat, 06 Jun 2026 02:41:08 +0000
Message-ID: <528643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528643
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Building `libtpms` will fail when `nixpkgs.hostPlatform.gcc.{arch,tune}` is `x86-64-v4` or `znver5`.
Using `x86-64-v3`, `x86-64-v2` or the default `x86-64` as in https://github.com/NixOS/nixpkgs/blob/f3ce60d5372cbb1490033766bdd4748dc0128e86/lib/systems/architectures.nix#L8-L9 will be fine.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jwyyd70pvl9w49galw8hicfkv00ck7yr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/4zj71jl4kamb2jcmqi6i1sn3xfqf0mvn-autoconf-2.73/bin/autoconf --force
autoreconf: running: /nix/store/4zj71jl4kamb2jcmqi6i1sn3xfqf0mvn-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:57: installing './compile'
configure.ac:13: installing './config.guess'
configure.ac:13: installing './config.sub'
configure.ac:14: installing './install-sh'
configure.ac:14: installing './missing'
src/Makefile.am: installing './depcomp'
parallel-tests: installing './test-driver'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/vvn2ns7ivhhxxg5fjgh23lhznyl3sjvx-bash-5.3p9/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2 --bindir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/bin --sbindir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/sbin --includedir=/nix/store/x892vghsr2y7v3yzhmnndy44jyjnr493-libtpms-0.10.2-dev/include --mandir=/nix/store/ai3f7l788fpwp6wc6152r5jfm3b6cjqd-libtpms-0.10.2-man/share/man --infodir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/share/info --docdir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/share/doc/libtpms --libdir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/lib --libexecdir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/libexec --localedir=/nix/store/3xkb80q5558qwz87m59ggc71rmkw1gi3-libtpms-0.10.2/share/locale --with-openssl --with-tpm2
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for a BSD-compatible install... /nix/store/a19la4z4k5k79vm9p1ighm40swvbrxam-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/a19la4z4k5k79vm9p1ighm40swvbrxam-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for debug-enabled build... no
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C23 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking whether the linker accepts -Wl,--version-script=./src/test.syms... yes
Building with TPM2 support
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for AES_set_encrypt_key in -lcrypto... yes
checking for openssl/aes.h... yes
Building with openssl crypto library
checking for EVP_CIPHER_CTX_new in -lcrypto... yes
checking for EVP_EncryptInit_ex in -lcrypto... yes
checking for EVP_aes_128_cbc in -lcrypto... yes
checking for EVP_des_ede3_cbc in -lcrypto... yes
checking for EVP_camellia_128_cbc in -lcrypto... yes
checking for DES_random_key in -lcrypto... yes
checking for EVP_CIPHER_CTX_iv in -lcrypto... yes
checking for EC_KEY_set_group in -lcrypto... yes
checking for EC_KEY_generate_key in -lcrypto... yes
checking for EC_KEY_get0_private_key in -lcrypto... yes
checking for ECDSA_SIG_new in -lcrypto... yes
checking for ECDSA_SIG_set0 in -lcrypto... yes
checking for ECDSA_do_verify in -lcrypto... yes
checking for ECDSA_do_sign in -lcrypto... yes
checking for EC_KEY_set_group in -lcrypto... (cached) yes
checking for RSA_set0_key in -lcrypto... yes
checking for RSA_set0_factors in -lcrypto... yes
checking for RSA_set0_crt_params in -lcrypto... yes
checking for RSA_generate_key_ex in -lcrypto... yes
checking for EVP_PKEY_CTX_new in -lcrypto... yes
checking for EVP_PKEY_assign in -lcrypto... yes
checking for EVP_PKEY_encrypt_init in -lcrypto... yes
checking for EVP_PKEY_encrypt in -lcrypto... yes
checking for EVP_PKEY_decrypt_init in -lcrypto... yes
checking for EVP_PKEY_decrypt in -lcrypto... yes
checking for EVP_PKEY_sign_init in -lcrypto... yes
checking for EVP_PKEY_sign in -lcrypto... yes
checking for EVP_PKEY_verify_init in -lcrypto... yes
checking for EVP_PKEY_verify in -lcrypto... yes
checking for EVP_get_digestbyname in -lcrypto... yes
checking whether EVP_PKEY_CTX_set0_rsa_oaep_label is defined in <openssl/rsa.h>... no
checking for EVP_PKEY_CTX_set0_rsa_oaep_label in -lcrypto... yes
checking whether EVP_PKEY_CTX_set_rsa_padding is defined in <openssl/rsa.h>... no
checking for EVP_PKEY_CTX_set_rsa_padding in -lcrypto... yes
checking whether EVP_PKEY_CTX_set_rsa_oaep_md is defined in <openssl/rsa.h>... no
checking for EVP_PKEY_CTX_set_rsa_oaep_md in -lcrypto... yes
checking whether EVP_PKEY_CTX_set_signature_md is defined in <openssl/evp.h>... no
checking for EVP_PKEY_CTX_set_signature_md in -lcrypto... yes
checking whether OSSL_KDF_NAME_SSKDF is defined in <openssl/core_names.h>... yes
checking for EC_POINT_get_affine_coordinates in -lcrypto... yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/nqhnr3caasmyi8p15qvsxs4y5qv2340n-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/mcah9vs224vdfh2z76r8cip2acm429lc-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/mcah9vs224vdfh2z76r8cip2acm429lc-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/mcah9vs224vdfh2z76r8cip2acm429lc-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/a19la4z4k5k79vm9p1ighm40swvbrxam-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/a19la4z4k5k79vm9p1ighm40swvbrxam-coreutils-9.11/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C23 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for size_t... yes
checking for clock_gettime in -lc... yes
checking whether linker supports -Wl,-z,relro... yes
checking whether linker supports -Wl,-z,now... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating dist/libtpms.spec
config.status: creating include/Makefile
config.status: creating include/libtpms/Makefile
config.status: creating include/libtpms/tpm_library.h
config.status: creating man/Makefile
config.status: creating man/man3/Makefile
config.status: creating src/Makefile
config.status: creating libtpms.pc
config.status: creating tests/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands

AM_CFLAGS=-g -O2 -DUSE_OPENSSL_FUNCTIONS_SYMMETRIC=1 -DUSE_OPENSSL_FUNCTIONS_EC=1 -DUSE_OPENSSL_FUNCTIONS_ECDSA=1 -DUSE_OPENSSL_FUNCTIONS_RSA=1 -DUSE_OPENSSL_FUNCTIONS_SSKDF=1 -DUSE_EC_POINT_GET_AFFINE_COORDINATES_API=1  -Wall -Werror -Wshadow -Wreturn-type -Wsign-compare -Wno-self-assign -Wmissing-prototypes
HARDENING_CFLAGS=
HARDENING_LDFLAGS= -Wl,-z,relro -Wl,-z,now
AM_LDFLAGS= 

Version to build        : 0.10.2
Crypto library          : openssl
Debug build             : no
With TPM1.2 support     : yes
With TPM2 support       : yes
HAVE_VERSION_SCRIPT     : yes
Use openssl crypto for  : symmetric (AES, TDES) general elliptic curve (EC) elliptic curve (ECDSA) RSA SSKDF (KDFe) 
Test coverage           : no
Static build            : no
Statically linked tests : no


Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j7 SHELL=/nix/store/vvn2ns7ivhhxxg5fjgh23lhznyl3sjvx-bash-5.3p9/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in include
make[2]: Entering directory '/build/source/include'
Making all in libtpms
make[3]: Entering directory '/build/source/include/libtpms'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/include/libtpms'
make[3]: Entering directory '/build/source/include'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/include'
make[2]: Leaving directory '/build/source/include'
Making all in man
make[2]: Entering directory '/build/source/man'
Making all in man3
make[3]: Entering directory '/build/source/man/man3'
make[3]: Leaving directory '/build/source/man/man3'
make[3]: Entering directory '/build/source/man'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/source/man'
make[2]: Leaving directory '/build/source/man'
Making all in src
make[2]: Entering directory '/build/source/src'
  CC       libtpms_la-disabled_interface.lo
  CC       libtpms_la-tpm_debug.lo
  CC       libtpms_la-tpm_library.lo
  CC       libtpms_la-tpm_memory.lo
  CC       libtpms_la-tpm_nvfile.lo
  CC       libtpms_tpm12_la-tpm_tpm12_interface.lo
  CC       libtpms_tpm12_la-tpm_tpm12_tis.lo
  CC       tpm12/libtpms_tpm12_la-tpm_crypto.lo
  CC       libtpms_tpm2_la-tpm_tpm2_interface.lo
  CC       libtpms_tpm2_la-tpm_tpm2_tis.lo
  CC       tpm2/libtpms_tpm2_la-BackwardsCompatibilityBitArray.lo
  CC       tpm2/libtpms_tpm2_la-BackwardsCompatibilityObject.lo
  CC       tpm2/libtpms_tpm2_la-LibtpmsCallbacks.lo
  CC       tpm2/libtpms_tpm2_la-NVMarshal.lo
  CC       tpm2/libtpms_tpm2_la-RuntimeAlgorithm.lo
  CC       tpm2/libtpms_tpm2_la-RuntimeAttributes.lo
  CC       tpm2/libtpms_tpm2_la-RuntimeCommands.lo
  CC       tpm2/libtpms_tpm2_la-RuntimeProfile.lo
  CC       tpm2/libtpms_tpm2_la-StateMarshal.lo
  CC       tpm2/libtpms_tpm2_la-Volatile.lo
  CC       tpm12/libtpms_tpm12_la-tpm_admin.lo
  CC       tpm12/libtpms_tpm12_la-tpm_audit.lo
  CC       tpm12/libtpms_tpm12_la-tpm_auth.lo
  CC       tpm12/libtpms_tpm12_la-tpm_cryptoh.lo
  CC       tpm12/libtpms_tpm12_la-tpm_counter.lo
  CC       tpm12/libtpms_tpm12_la-tpm_daa.lo
  CC       tpm12/libtpms_tpm12_la-tpm_delegate.lo
  CC       tpm12/libtpms_tpm12_la-tpm_digest.lo
  CC       tpm12/libtpms_tpm12_la-tpm_error.lo
  CC       tpm12/libtpms_tpm12_la-tpm_global.lo
  CC       tpm12/libtpms_tpm12_la-tpm_identity.lo
  CC       tpm12/libtpms_tpm12_la-tpm_init.lo
  CC       tpm12/libtpms_tpm12_la-tpm_libtpms_io.lo
  CC       tpm12/libtpms_tpm12_la-tpm_key.lo
  CC       tpm12/libtpms_tpm12_la-tpm_load.lo
  CC       tpm12/libtpms_tpm12_la-tpm_maint.lo
  CC       tpm12/libtpms_tpm12_la-tpm_migration.lo
  CC       tpm12/libtpms_tpm12_la-tpm_nonce.lo
  CC       tpm12/libtpms_tpm12_la-tpm_nvram.lo
  CC       tpm12/libtpms_tpm12_la-tpm_openssl_helpers.lo
  CC       tpm12/libtpms_tpm12_la-tpm_owner.lo
  CC       tpm12/libtpms_tpm12_la-tpm_pcr.lo
  CC       tpm12/libtpms_tpm12_la-tpm_permanent.lo
  CC       tpm12/libtpms_tpm12_la-tpm_platform.lo
  CC       tpm12/libtpms_tpm12_la-tpm_process.lo
  CC       tpm12/libtpms_tpm12_la-tpm_secret.lo
  CC       tpm12/libtpms_tpm12_la-tpm_session.lo
  CC       tpm12/libtpms_tpm12_la-tpm_sizedbuffer.lo
  CC       tpm12/libtpms_tpm12_la-tpm_startup.lo
  CC       tpm12/libtpms_tpm12_la-tpm_store.lo
  CC       tpm12/libtpms_tpm12_la-tpm_storage.lo
  CC       tpm12/libtpms_tpm12_la-tpm_ticks.lo
  CC       tpm12/libtpms_tpm12_la-tpm_time.lo
  CC       tpm12/libtpms_tpm12_la-tpm_transport.lo
  CC       tpm12/libtpms_tpm12_la-tpm_ver.lo
  CC       tpm12/libtpms_tpm12_la-tpm_svnrevision.lo
  CC       tpm2/libtpms_tpm2_la-ACT_spt.lo
  CC       tpm2/libtpms_tpm2_la-ACTCommands.lo
  CC       tpm2/libtpms_tpm2_la-AlgorithmCap.lo
  CC       tpm2/libtpms_tpm2_la-AlgorithmTests.lo
  CC       tpm2/libtpms_tpm2_la-AsymmetricCommands.lo
  CC       tpm2/libtpms_tpm2_la-AttestationCommands.lo
  CC       tpm2/libtpms_tpm2_la-Attest_spt.lo
  CC       tpm2/libtpms_tpm2_la-AuditCommands.lo
  CC       tpm2/libtpms_tpm2_la-Bits.lo
  CC       tpm2/libtpms_tpm2_la-BnEccConstants.lo
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:245:25:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 16 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 2 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:245:25:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 0 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 66 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:245:25:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 0 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 130 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:261:5:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 16 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 2 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:261:5:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 0 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 66 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
In function 'MakeIv',
    inlined from 'TestSymmetricAlgorithm' at tpm2/AlgorithmTests.c:261:5:
tpm2/AlgorithmTests.c:217:23: error: writing 64 bytes into a region of size 0 [-Werror=stringop-overflow=]
  217 |                 *iv++ = i;
      |                 ~~~~~~^~~
tpm2/AlgorithmTests.c: In function 'TestSymmetricAlgorithm':
tpm2/AlgorithmTests.c:230:21: note: at offset 130 into destination object 'iv' of size 18
  230 |     static TPM2B_IV iv;
      |                     ^~
  CC       tpm2/libtpms_tpm2_la-BnConvert.lo
At top level:
cc1: note: unrecognized command-line option '-Wno-self-assign' may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
  CC       tpm2/libtpms_tpm2_la-BnMath.lo
make[2]: *** [Makefile:2543: tpm2/libtpms_tpm2_la-AlgorithmTests.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:527: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:434: all] Error 2
```
### Additional context

Inlining is from https://github.com/stefanberger/libtpms/blob/03ff2481e133540be3b3ffe3daa1483d2a73d967/src/tpm2/AlgorithmTests.c#L245

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260603.6b31628`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`

### Notify maintainers

@baloo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528643
