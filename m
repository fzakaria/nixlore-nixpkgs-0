From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.donut-shellcode: clear executable-stack flag
Date: Tue, 19 May 2026 08:57:55 +0000
Message-ID: <521863.c4486097380@nixpkgs.nixlore.dev>
In-Reply-To: <521863@nixpkgs.nixlore.dev>
References: <521863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521863#issuecomment-4486097380
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521863`
Commit: [`bc1e3b078bc28b68a51b4c863152e241a7c8e470`](https://github.com/NixOS/nixpkgs/commit/bc1e3b078bc28b68a51b4c863152e241a7c8e470) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc1e3b078bc28b68a51b4c863152e241a7c8e470..pull/521863/head))
Merge: [`aae2510cabd4811354528cc0c87c6e72e6bd80db`](https://github.com/NixOS/nixpkgs/commit/aae2510cabd4811354528cc0c87c6e72e6bd80db)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26086781190

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.donut-shellcode
- python313Packages.donut-shellcode.dist
- python314Packages.donut-shellcode
- python314Packages.donut-shellcode.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.donut-shellcode
- python313Packages.donut-shellcode.dist
- python314Packages.donut-shellcode
- python314Packages.donut-shellcode.dist

---

Error logs: `aarch64-linux`

python313Packages.donut-shellcode
<pre>      |               ^~~~~~~~~~~~~~~~~~~~~
In function ‘b64_encode’,
    inlined from ‘base64_template’ at format.c:131:10:
format.c:111:12: warning: ‘i’ may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  111 |     while(i!=0) { *out++ = &#x27;=&#x27;; i--; }
      |           ~^~~
format.c: In function ‘base64_template’:
format.c:75:14: note: ‘i’ was declared here
   75 |     uint32_t i, len, x;
      |              ^
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Iinclude -I/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/include/python3.13 -c hash.c -o build/temp.linux-aarch64-cpython-313/hash.o
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Iinclude -I/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/include/python3.13 -c loader/clib.c -o build/temp.linux-aarch64-cpython-313/loader/clib.o
creating build/lib.linux-aarch64-cpython-313
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.86/lib -L/nix/store/irxa56l8k19m93m2pdrcfswhc8nwfcyg-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.86/lib -L/nix/store/irxa56l8k19m93m2pdrcfswhc8nwfcyg-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-313/donut.o build/temp.linux-aarch64-cpython-313/donutmodule.o build/temp.linux-aarch64-cpython-313/encrypt.o build/temp.linux-aarch64-cpython-313/format.o build/temp.linux-aarch64-cpython-313/hash.o build/temp.linux-aarch64-cpython-313/loader/clib.o lib/aplib64.a -Llib -L/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib -o build/lib.linux-aarch64-cpython-313/donut.cpython-313-aarch64-linux-gnu.so
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: lib/aplib64.a(elfstubs.o): Relocations in generic ELF (EM: 62)
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: lib/aplib64.a: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
error: command &#x27;/nix/store/xvvipinc7wngr82akl5i61bxdh10rajw-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.donut-shellcode
<pre>      |               ^~~~~~~~~~~~~~~~~~~~~
In function ‘b64_encode’,
    inlined from ‘base64_template’ at format.c:131:10:
format.c:111:12: warning: ‘i’ may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  111 |     while(i!=0) { *out++ = &#x27;=&#x27;; i--; }
      |           ~^~~
format.c: In function ‘base64_template’:
format.c:75:14: note: ‘i’ was declared here
   75 |     uint32_t i, len, x;
      |              ^
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Iinclude -I/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/include/python3.14 -c hash.c -o build/temp.linux-aarch64-cpython-314/hash.o
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Iinclude -I/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/include/python3.14 -c loader/clib.c -o build/temp.linux-aarch64-cpython-314/loader/clib.o
creating build/lib.linux-aarch64-cpython-314
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.86/lib -L/nix/store/irxa56l8k19m93m2pdrcfswhc8nwfcyg-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.86/lib -L/nix/store/irxa56l8k19m93m2pdrcfswhc8nwfcyg-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/donut.o build/temp.linux-aarch64-cpython-314/donutmodule.o build/temp.linux-aarch64-cpython-314/encrypt.o build/temp.linux-aarch64-cpython-314/format.o build/temp.linux-aarch64-cpython-314/hash.o build/temp.linux-aarch64-cpython-314/loader/clib.o lib/aplib64.a -Llib -L/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib -o build/lib.linux-aarch64-cpython-314/donut.cpython-314-aarch64-linux-gnu.so
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: lib/aplib64.a(elfstubs.o): Relocations in generic ELF (EM: 62)
/nix/store/lp42hn5ax7xf2j5vlyfggjrj9hdmddpi-binutils-2.46/bin/ld.bfd: lib/aplib64.a: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
error: command &#x27;/nix/store/xvvipinc7wngr82akl5i61bxdh10rajw-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.donut-shellcode
- python313Packages.donut-shellcode.dist
- python314Packages.donut-shellcode
- python314Packages.donut-shellcode.dist

---

Error logs: `x86_64-darwin`

python313Packages.donut-shellcode
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command &#x27;/nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.donut-shellcode
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command &#x27;/nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.donut-shellcode
- python313Packages.donut-shellcode.dist
- python314Packages.donut-shellcode
- python314Packages.donut-shellcode.dist

---

Error logs: `aarch64-darwin`

python313Packages.donut-shellcode
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command &#x27;/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.donut-shellcode
<pre>ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib&#x27;
ld: warning: directory not found for option &#x27;-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib&#x27;
ld: unknown option: -z
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command &#x27;/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
