From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: patch lld.py to match '64' on basename
Date: Sat, 18 Apr 2026 18:06:07 +0000
Message-ID: <511193.c4274280283@nixpkgs.nixlore.dev>
In-Reply-To: <511193@nixpkgs.nixlore.dev>
References: <511193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511193#issuecomment-4274280283
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds successfully on local aarch64-darwin, so test suite didn't additionally break:

```
[100%] Built target binaryen-unittests
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-opt
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-metadce
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm2js
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-emscripten-finalize
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-as
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-dis
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-ctor-eval
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-shell
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-merge
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-fuzz-types
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-fuzz-lattices
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-reduce
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/wasm-split
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin/binaryen-unittests
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/lib/libbinaryen.dylib
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/include/binaryen-c.h
-- Installing: /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/include/wasm-delegations.def
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-83062-699029099/ in /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129...
patching script interpreter paths in /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129
stripping (with command strip and flags -S) in  /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/lib /nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129/bin
/nix/store/nnrfrbp04snck832j8ch3r1f9gw1d5r2-binaryen-129
```


Assuming all green on ofborg, this should be a transparent dropin change that just avoids the occasionally flaky test now.
