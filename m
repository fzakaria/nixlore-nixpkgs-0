From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: use system onnxruntime, make profiling phase cheaper, prune patches
Date: Tue, 26 Aug 2025 10:37:04 +0000
Message-ID: <436667.c3223605176@nixpkgs.nixlore.dev>
In-Reply-To: <436667@nixpkgs.nixlore.dev>
References: <436667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436667#issuecomment-3223605176
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The worst of *newly added* paths in the runtime closure of `firefox-unwrapped` and their (unpacked) sizes:
```
46436   /nix/store/cinzxvdgsccgmybj9yvzf7f5g9hbg8ww-onnxruntime-1.22.0
48900   /nix/store/lc7l8j61ycza4851yzij9sil50b1f1ly-clang-19.1.7
49376   /nix/store/jz7wvmpyi38zgdwfzma04qmcpy8p545x-clang-20.1.8
99112   /nix/store/dbwfcqy91k8qc8m85v18r5w16r4rg6nb-llvm-19.1.7
117036  /nix/store/gy0a92mr12k85kyrfpcc8xy9gr7f23yi-llvm-20.1.8
253992  /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0
513888  /nix/store/y6rdxmhv77wqmm880m28j3jsy5sz1g7h-llvm-19.1.7-lib
562236  /nix/store/gz2rq9ay713xg8ww7wijnbzdni37smfp-llvm-20.1.8-lib
827688  /nix/store/nh4ir1ylpnirrvp5jqddf4p072c7kf02-clang-19.1.7-lib
852456  /nix/store/6rn84nnl2qkf0ssvb3zfz6833z62cx3y-rustc-1.89.0
853700  /nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib
```
(this is on master, x86_64-linux)
