From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.libtorch-ffi: skip the libtorch download explicitly
Date: Mon, 07 Dec 2026 21:09:28 +0000
Message-ID: <598927.c7496204391@nixpkgs.nixlore.dev>
In-Reply-To: <598927@nixpkgs.nixlore.dev>
References: <598927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598927#issuecomment-7496204391
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598927`
Commit: `d64e81dbdd170665a5dcf9447ffc4cefa4c08ff4`

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- haskellPackages.dataframe-hasktorch
- haskellPackages.libtorch-ffi
- haskellPackages.hasktorch
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.ihaskell-dataframe

---

haskellPackages.libtorch-ffi
<pre>Preprocessing test suite &#x27;spec&#x27; for libtorch-ffi-2.0.2.0...
Building test suite &#x27;spec&#x27; for libtorch-ffi-2.0.2.0...
[1 of 6] Compiling BasicSpec        ( test/BasicSpec.hs, dist/build/spec/spec-tmp/BasicSpec.o )
[2 of 6] Compiling CudaSpec         ( test/CudaSpec.hs, dist/build/spec/spec-tmp/CudaSpec.o )
[3 of 6] Compiling GeneratorSpec    ( test/GeneratorSpec.hs, dist/build/spec/spec-tmp/GeneratorSpec.o )
[4 of 6] Compiling MemorySpec       ( test/MemorySpec.hs, dist/build/spec/spec-tmp/MemorySpec.o )
[5 of 6] Compiling MpsSpec          ( test/MpsSpec.hs, dist/build/spec/spec-tmp/MpsSpec.o )
[6 of 6] Compiling Main             ( test/Spec.hs, dist/build/spec/spec-tmp/Main.o )
[7 of 7] Linking dist/build/spec/spec
buildPhase completed in 1 minutes 55 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running 1 test suites...
Test suite spec: RUNNING...
dyld[89397]: Library not loaded: /opt/homebrew/opt/libomp/lib/libomp.dylib
  Referenced from: &lt;8A7009C4-91D3-333A-A4A7-B4F29FDDD259&gt; /nix/store/h6ql1zp8qiz4s169bsalwkkhfycg40b6-libtorch-2.9.0/lib/libtorch_cpu.dylib
  Reason: tried: &#x27;/opt/homebrew/opt/libomp/lib/libomp.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/opt/homebrew/opt/libomp/lib/libomp.dylib&#x27; (no such file), &#x27;/opt/homebrew/opt/libomp/lib/libomp.dylib&#x27; (no such file)
Test suite spec: FAIL
Test suite logged to: dist/test/libtorch-ffi-2.0.2.0-spec.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

libtorch-ffi now gets past configure without trying to download libtorch, and its tests then stop at the libomp path that #598913 fixes on master. The others depend on it.
