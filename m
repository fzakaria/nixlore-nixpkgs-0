From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: 0.31.5 -> 0.31.6
Date: Wed, 10 Dec 2025 21:58:16 +0000
Message-ID: <468664.c3639130804@nixpkgs.nixlore.dev>
In-Reply-To: <468664@nixpkgs.nixlore.dev>
References: <468664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468664#issuecomment-3639130804
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468664`
Commit: [`b7ed7f63d71e7906a35db63261008d240740bc07`](https://github.com/NixOS/nixpkgs/commit/b7ed7f63d71e7906a35db63261008d240740bc07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ed7f63d71e7906a35db63261008d240740bc07..pull/468664/head))
Merge: [`78c2bb012aa7701cb57cbec4e6379f0ef6f3960c`](https://github.com/NixOS/nixpkgs/commit/78c2bb012aa7701cb57cbec4e6379f0ef6f3960c)

Logs: https://github.com/bandithedoge/nixpkgs-review-gha/actions/runs/20114306673

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- splitcode

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- splitcode

---

Error logs: `x86_64-darwin`

splitcode
<pre>In file included from /nix/build/nix-7231-4180553070/source/ext/zlib-ng/arch/x86/../../deflate.h:13:
/nix/build/nix-7231-4180553070/source/ext/zlib-ng/arch/x86/../../zutil.h:114:11: warning: &#x27;OS_CODE&#x27; macro redefined [-Wmacro-redefined]
  114 | #  define OS_CODE 19
      |           ^
/nix/build/nix-7231-4180553070/source/ext/zlib-ng/arch/x86/../../zutil.h:102:11: note: previous definition is here
  102 | #  define OS_CODE  7
      |           ^
1 warning generated.
[ 96%] Building C object CMakeFiles/zlib.dir/gzread.c.o
[ 97%] Building C object CMakeFiles/zlib.dir/gzlib.c.o
[ 98%] Building C object CMakeFiles/zlib.dir/gzwrite.c.o
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-fno-semantic-interposition&#x27; [-Wunused-command-line-argument]
[100%] Linking C shared library libz.dylib
[100%] Built target zlib
[ 90%] No install step for &#x27;zlib-ng&#x27;
[ 95%] Completed &#x27;zlib-ng&#x27;
[ 95%] Built target zlib-ng
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- splitcode

---

Error logs: `aarch64-darwin`

splitcode
<pre>^[Output OK]
cat ./func_tests/mx.txt
^[Output OK]
./src/splitcode --assign -B B,D,E --bclen=20 -c ./func_tests/config_fastassign_2.txt --pipe --mod-names -u ./func_tests/unassign.fq -m ./func_tests/mx.txt ./func_tests/nest.test.3.R1.fq
^[Output OK]
cat ./func_tests/unassign.fq
^[Output OK]
cat ./func_tests/mx.txt
^[Output OK]
./src/splitcode --assign --assign --x-only --nFastqs=2 --empty N -x &quot;0:0&lt;R1&gt;0:-1,&lt;R1[10]&gt;{adapter},{adapter}&lt;R1[1-65]&gt;,2:0&lt;R2[1-65]&gt;&quot; --gzip --mod-names --bclen=20 -t 1 -c ./func_tests/config_sm.txt --mapping=/dev/null --pipe ./func_tests/smR1.fastq.gz ./func_tests/smR2.fastq.gz
^[Output OK]
./src/splitcode --assign --trim-only --pipe --from-name=0,0,2,:: ./func_tests/from_name.fq
^[Output OK]
./src/splitcode --assign --trim-only --pipe --from-name=&quot;0,0,0,::;0,0,0,::+&quot; -b GTTTA -d 1 --revcomp=1 --mod-names ./func_tests/from_name.fq
^[Output OK]
./src/splitcode --assign --trim-only --pipe --random=0,2,25 ./func_tests/from_name.fq
^[Output OK]
./src/splitcode --assign --trim-only --pipe  -x &quot;&lt;umi{:}&gt;&quot; --random=0,-1,25 ./func_tests/from_name.fq
./func_tests/runtests.sh: line 33:  7888 Trace/BPT trap: 5          ./src/splitcode --assign --trim-only --pipe -x &quot;&lt;umi{:}&gt;&quot; --random=0,-1,25 ./func_tests/from_name.fq
^[Output incorrect! Expected: 30b84f54f195c1e499cafb33acb1b2bf Actual: d41d8cd98f00b204e9800998ecf8427e]</pre>
