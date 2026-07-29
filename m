From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qemu
Date: Wed, 29 Jul 2026 18:29:41 +0000
Message-ID: <547163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547163
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nixpkgs unstable no longer builds qemu with the `minimal = true` override

1. checkout nixpkgs unstable (I last tried with 624af665418d3c65d544145b4d34ad696439570e)
2. nix-build -E 'with import ./. {}; pkgs.qemu.override { minimal = true; }'

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
the log is > 8000 lines long, here is the tail

[5922/6432] Compiling C object tests/qtest/arm-cpu-features.p/arm-cpu-features.c.o
[5923/6432] Compiling C object tests/qtest/migration-test.p/migration-test.c.o
[5924/6432] Compiling C object tests/qtest/migration-test.p/migration_bootfile.c.o
[5925/6432] Compiling C object tests/qtest/migration-test.p/migration_framework.c.o
[5926/6432] Compiling C object tests/qtest/migration-test.p/migration_migration-qmp.c.o
[5927/6432] Compiling C object tests/qtest/migration-test.p/migration_compression-tests.c.o
[5928/6432] Compiling C object tests/qtest/migration-test.p/migration_migration-util.c.o
[5929/6432] Compiling C object tests/qtest/migration-test.p/migration_cpr-tests.c.o
[5930/6432] Compiling C object tests/qtest/migration-test.p/migration_file-tests.c.o
[5931/6432] Compiling C object tests/qtest/migration-test.p/migration_misc-tests.c.o
[5932/6432] Compiling C object tests/qtest/migration-test.p/migration_postcopy-tests.c.o
[5933/6432] Compiling C object tests/qtest/migration-test.p/migration_precopy-tests.c.o
[5934/6432] Compiling C object tests/qtest/migration-test.p/migration_tls-tests.c.o
FAILED: [code=1] tests/qtest/migration-test.p/migration_tls-tests.c.o 
gcc -m64 -Itests/qtest/migration-test.p -Itests/qtest -I../tests/qtest -I. -Iqapi -Itrace -Iui -Iui/shader -I/nix/store/90j6gvan95kabw7cqxim5mf5f72jwna7-gnutls-3.8.13-dev/include -I/nix/store/593rzz2xs5i67biyv2hz898j6v5ylms0-glib-2.88.1-dev/include/glib-2.0 -I/nix/store/y3z5sr16sxd50bgcn2zkn46afn8fy0na-glib-2.88.1/lib/glib-2.0/include -I/nix/store/593rzz2xs5i67biyv2hz898j6v5ylms0-glib-2.88.1-dev/include -fdiagnostics-color=auto -Wall -Winvalid-pch -std=gnu11 -O2 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=zero -fzero-init-padding-bits=all -fzero-call-used-regs=used-gpr -fstack-protector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-overflow=2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-fallthrough=2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes -Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant-decls -Wshadow=local -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Wwrite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value -isystem /build/qemu-11.0.2/linux-headers -isystem linux-headers -iquote . -iquote /build/qemu-11.0.2 -iquote /build/qemu-11.0.2/include -iquote /build/qemu-11.0.2/host/include/x86_64 -iquote /build/qemu-11.0.2/host/include/generic -iquote /build/qemu-11.0.2/tcg/x86_64 -pthread -fPIE -MD -MQ tests/qtest/migration-test.p/migration_tls-tests.c.o -MF tests/qtest/migration-test.p/migration_tls-tests.c.o.d -o tests/qtest/migration-test.p/migration_tls-tests.c.o -c ../tests/qtest/migration/tls-tests.c
../tests/qtest/migration/tls-tests.c: In function 'migrate_hook_start_tls_x509_no_host':
../tests/qtest/migration/tls-tests.c:510:5: error: unknown type name 'TestMigrateTLSX509'
  510 |     TestMigrateTLSX509 args = {
      |     ^~~~~~~~~~~~~~~~~~
../tests/qtest/migration/tls-tests.c:511:9: error: field name not in record or union initializer
  511 |         .verifyclient = true,
      |         ^
../tests/qtest/migration/tls-tests.c:511:9: note: (near initialization for 'args')
../tests/qtest/migration/tls-tests.c:512:9: error: field name not in record or union initializer
  512 |         .clientcert = true,
      |         ^
../tests/qtest/migration/tls-tests.c:512:9: note: (near initialization for 'args')
../tests/qtest/migration/tls-tests.c:512:23: warning: excess elements in scalar initializer
  512 |         .clientcert = true,
      |                       ^~~~
../tests/qtest/migration/tls-tests.c:512:23: note: (near initialization for 'args')
../tests/qtest/migration/tls-tests.c:513:9: error: field name not in record or union initializer
  513 |         .authzclient = true,
      |         ^
../tests/qtest/migration/tls-tests.c:513:9: note: (near initialization for 'args')
../tests/qtest/migration/tls-tests.c:513:24: warning: excess elements in scalar initializer
  513 |         .authzclient = true,
      |                        ^~~~
../tests/qtest/migration/tls-tests.c:513:24: note: (near initialization for 'args')
../tests/qtest/migration/tls-tests.c:515:5: error: unknown type name 'TestMigrateTLSX509Data'
  515 |     TestMigrateTLSX509Data *data = migrate_hook_start_tls_x509_common(from, to,
      |     ^~~~~~~~~~~~~~~~~~~~~~
../tests/qtest/migration/tls-tests.c:515:36: error: implicit declaration of function 'migrate_hook_start_tls_x509_common'; did you mean 'migrate_hook_start_tls_psk_common'? [-Wimplicit-function-declaration]
  515 |     TestMigrateTLSX509Data *data = migrate_hook_start_tls_x509_common(from, to,
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                    migrate_hook_start_tls_psk_common
../tests/qtest/migration/tls-tests.c:515:36: warning: nested extern declaration of 'migrate_hook_start_tls_x509_common' [-Wnested-externs]
../tests/qtest/migration/tls-tests.c:515:36: error: initialization of 'int *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
../tests/qtest/migration/tls-tests.c: In function 'test_precopy_tcp_tls_no_hostname':
../tests/qtest/migration/tls-tests.c:528:22: error: 'migrate_hook_end_tls_x509' undeclared (first use in this function); did you mean 'migrate_hook_end_tls_psk'?
  528 |     args->end_hook = migrate_hook_end_tls_x509;
      |                      ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                      migrate_hook_end_tls_psk
../tests/qtest/migration/tls-tests.c:528:22: note: each undeclared identifier is reported only once for each function it appears in
[5935/6432] Compiling C object tests/qtest/migration-test.p/.._unit_crypto-tls-psk-helpers.c.o
ninja: build stopped: subcommand failed.


full log at https://gist.github.com/telent/94e48ba4345e4518b02a72cca6765386 if you want to see everything that came before
```

### Additional context

I realise after writing this that I don't know if it's even supposed to work, but it always used to :-)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.05 (Yarara), 26.05.git.569d57850992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(dan): `""`
 - channels(root): `"nixos-25.11, telent-nixos-config"`
 - nixpkgs: `/nix/store/pq5i4y66xhcpcb0xylryk5j501zmhyq0-nixos-25.11/nixos`

### Notify maintainers

@alyssais 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547163
