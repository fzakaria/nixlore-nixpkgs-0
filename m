From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.generic-builder: support GHC's wasm interpreter
Date: Thu, 20 Aug 2026 21:05:16 +0000
Message-ID: <553410.c5361653341@nixpkgs.nixlore.dev>
In-Reply-To: <553410@nixpkgs.nixlore.dev>
References: <553410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553410#issuecomment-5361653341
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR description with how to verify the changes with a reproducer.

For reference, the commits address these successive failures:
1. `iserv-proxy` pulls in `network`, which fails for WASI:
   > include/HsNet.h:147:10: error: call to undeclared function 'getnameinfo'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
2. the interpreter starts but Node is absent:
   > env: ‘node’: No such file or directory
   > <no location info>: error: External interpreter terminated (127)
3. profiling build exposes the final problem:
   > src/Repro.hs:8:9: fatal:
   > cannot find object file ‘dist/build/Repro/Splice.p_dyn_o’
   > while linking an interpreted expression
