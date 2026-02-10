From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Tue, 10 Feb 2026 08:41:10 +0000
Message-ID: <488333.c3876179272@nixpkgs.nixlore.dev>
In-Reply-To: <488333@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#issuecomment-3876179272
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is due to arrow-cpp not building because of failing test.
```
arrow-cpp> 
arrow-cpp> Total Test time (real) = 255.00 sec
arrow-cpp> 
arrow-cpp> The following tests FAILED:
arrow-cpp>       76 - arrow-azurefs-test (Failed)                       arrow-tests filesystem unittest
arrow-cpp> Errors while running CTest
error: Cannot build '/nix/store/6gxqksy185f80pb73vnfbxgpxz9ibnn9-arrow-cpp-22.0.0.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/ml6wf16i1rxv3r76w3sr70zdk7gm872q-arrow-cpp-22.0.0
       Last 25 log lines:
       >       '    at GetAddrInfoReqWrap.emitLookup [as callback] (node:net:1523:9)\n' +
       >       '    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:134:8)\n' +
       >       "    at GetAddrInfoReqWrap.callbackTrampoline (node:internal/async_hooks:130:17)', message: 'connect EPERM 20.49.99.75:443 - Local (0.0.0.0:0)', name: 'Error'"
       >   ]
       > ]
       > /nix/build/nix-5076-3356793318/source/cpp/build/src/arrow/filesystem
       >
       >
       > 99% tests passed, 1 tests failed out of 96
       >
       > Label Time Summary:
       > arrow-compute-tests    =  90.04 sec*proc (15 tests)
       > arrow-tests            = 322.66 sec*proc (40 tests)
       > arrow_acero            =  98.31 sec*proc (14 tests)
       > arrow_dataset          = 161.13 sec*proc (14 tests)
       > arrow_substrait        =   3.75 sec*proc (1 test)
       > filesystem             =  86.34 sec*proc (4 tests)
       > parquet-tests          =  55.86 sec*proc (12 tests)
       > unittest               = 731.75 sec*proc (96 tests)
       >
       > Total Test time (real) = 255.00 sec
       >
       > The following tests FAILED:
       >        76 - arrow-azurefs-test (Failed)                       arrow-tests filesystem unittest
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/6gxqksy185f80pb73vnfbxgpxz9ibnn9-arrow-cpp-22.0.0.drv
```
