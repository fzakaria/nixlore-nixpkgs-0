From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Fri, 14 Nov 2025 23:08:25 +0000
Message-ID: <461728.c3534997131@nixpkgs.nixlore.dev>
In-Reply-To: <461728@nixpkgs.nixlore.dev>
References: <461728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461728#issuecomment-3534997131
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461728`
Commit: `84801fced78970fe9d1f26dadd4777ced4ceafc1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tetragon
- vpkedit

  :white_check_mark: 5 packages built:

- greetd-mini-wl-greeter
- ifdnfc-nci
- libnfc-nci
- nsd
- picolisp

---

Error logs: `x86_64-linux`

tetragon
<pre>./libbpf/bpf_core_read.h:296:34: note: expanded from macro &#x27;BPF_CORE_READ&#x27;
  296 |                 ___type(src, a, ##__VA_ARGS__) __r;                         \
      |                                                ^
process/bpf_execve_bprm_commit_creds.c:90:8: error: default initialization of an object of type &#x27;typeof (task-&gt;cred-&gt;gid.val)&#x27; (aka &#x27;const unsigned int&#x27;) leaves the object uninitialized [-Werror,-Wdefault-const-init-var-unsafe]
   90 |         gid = BPF_CORE_READ(task, cred, gid.val);
      |               ^
./libbpf/bpf_core_read.h:296:34: note: expanded from macro &#x27;BPF_CORE_READ&#x27;
  296 |                 ___type(src, a, ##clang -I./ -Wall -Werror -Wno-address-of-packed-member -Wno-compare-distinct-pointer-types -Wno-unknown-warning-option -O2 -I ./libbpf/ -I ./include/ -I ./lib -I ./tetragon/ -target bpf -mcpu=v2 -g -D__TARGET_ARCH_x86 -fdebug-default-version=4   -D__LARGE_BPF_PROG -D__V511_BPF_PROG -c process/bpf_generic_lsm_core.c -o objs/bpf_generic_lsm_core_v511.o
__VA_ARGS__) __r;                         \
      |                                                ^
Warning: supplying the --target bpf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang -I./ -Wall -Werror -Wno-address-of-packed-member -Wno-compare-distinct-pointer-types -Wno-unknown-warning-option -O2 -I ./libbpf/ -I ./include/ -I ./lib -I ./tetragon/ -target bpf -mcpu=v2 -g -D__TARGET_ARCH_x86 -fdebug-default-version=4   -D__LARGE_BPF_PROG -D__V511_BPF_PROG -c process/bpf_generic_lsm_output.c -o objs/bpf_generic_lsm_output_v511.o
Warning: supplying the --target bpf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang -I./ -Wall -Werror -Wno-address-of-packed-member -Wno-compare-distinct-pointer-types -Wno-unknown-warning-option -O2 -I ./libbpf/ -I ./include/ -I ./lib -I ./tetragon/ -target bpf -mcpu=v2 -g -D__TARGET_ARCH_x86 -fdebug-default-version=4   -D__LARGE_BPF_PROG -D__V511_BPF_PROG -c process/bpf_generic_lsm_ima_file.c -o objs/bpf_generic_lsm_ima_file_v511.o
2 errors generated.
make[1]: *** [Makefile:210: objs/bpf_execve_bprm_commit_creds.o] Error 1
make[1]: *** Waiting for unfinished jobs....
Warning: supplying the --target bpf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
make[1]: Leaving directory &#x27;/build/source/bpf&#x27;
make: *** [Makefile:135: tetragon-bpf-local] Error 2</pre>

vpkedit
<pre>                 from /build/source/build/vpkedit_autogen/mocs_compilation.cpp:18:
/build/source/build/vpkedit_autogen/OYUNA7OATR/../../../src/gui/previews/MDLPreview.h:152:21: error: field &#x27;rotation&#x27; has incomplete type &#x27;QQuaternion&#x27;
  152 |         QQuaternion rotation;
      |                     ^~~~~~~~
In file included from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qvariant.h:10,
                 from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtGui/qaction.h:13,
                 from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtGui/QAction:1,
                 from /build/source/build/vpkedit_autogen/MXUWEOXILK/../../../src/gui/EntryContextMenuData.h:3,
                 from /build/source/build/vpkedit_autogen/MXUWEOXILK/moc_EntryContextMenuData.cpp:9,
                 from /build/source/build/vpkedit_autogen/mocs_compilation.cpp:2:
/nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/include/QtCore/qmetatype.h:1549:1: note: forward declaration of &#x27;class QQuaternion&#x27;
 1549 | QT_FOR_EACH_STATIC_GUI_CLASS(QT_FORWARD_DECLARE_STATIC_TYPES_ITER)
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 93%] Building CXX object CMakeFiles/vpkedit.dir/src/gui/previews/AudioPreview.cpp.o
make[2]: *** [CMakeFiles/vpkedit.dir/build.make:236: CMakeFiles/vpkedit.dir/vpkedit_autogen/mocs_compilation.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 93%] Linking CXX executable vpkeditcli
[ 93%] Built target vpkeditcli
make[1]: *** [CMakeFiles/Makefile2:741: CMakeFiles/vpkedit.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
