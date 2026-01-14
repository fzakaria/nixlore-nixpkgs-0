From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 16:15:21 +0000
Message-ID: <480040.c3750348608@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3750348608
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480040`
Commit: `81579cec97b23d53b4baca9f46625d936985e33e`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- nitrokey-fido2-firmware
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.llama-stack-client
- python314Packages.llama-stack-client.dist
- python314Packages.torchao
- python314Packages.torchao.dist

  :white_check_mark: 53 packages built:

- atomic-operator
- atomic-operator.dist
- carburetor
- creds
- creds.dist
- mokuro
- mokuro.dist
- osc-cli
- osc-cli.dist
- owocr
- owocr.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.autofaiss
- python313Packages.autofaiss.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.fire
- python313Packages.fire.dist
- python313Packages.llama-stack-client
- python313Packages.llama-stack-client.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.nkdfu
- python313Packages.nkdfu.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.ssg
- python313Packages.ssg.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python314Packages.attacut
- python314Packages.attacut.dist
- python314Packages.autofaiss
- python314Packages.autofaiss.dist
- python314Packages.fire
- python314Packages.fire.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.nkdfu
- python314Packages.nkdfu.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist
- python314Packages.ssg
- python314Packages.ssg.dist
- tractor
- tractor.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>*** ../../crypto/tiny-AES-c/aes.c
*** ../../crypto/cifra/src/sha512.c
*** ../../crypto/cifra/src/blockwise.c
*** src/main.c
*** src/init.c
src/main.c: In function &#x27;main&#x27;:
src/main.c:55:5: error: too many arguments to function &#x27;device_init&#x27;; expected 0, have 2
   55 |     device_init(argc, argv);
      |     ^~~~~~~~~~~ ~~~~
In file included from src/app.h:11,
                 from ../../fido2/log.h:11,
                 from src/main.c:18:
src/solo.h:4:6: note: declared here
    4 | void device_init();
      |      ^~~~~~~~~~~
make[1]: *** [build/application.mk:67: src/main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

python314Packages.llama-stack-client
<pre>[gw11] linux -- Python 3.14.2 /nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14
tests/test_models.py:814: in test_discriminated_unions_invalid_data_uses_cache
    m = construct_type(
/nix/store/n69m01z2sqrfb3bi32mlrzx35qr7fvvd-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:502: in construct_type
    discriminator = _build_discriminated_union_meta(union=type_, meta_annotations=meta)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/n69m01z2sqrfb3bi32mlrzx35qr7fvvd-python3.14-llama-stack-client-0.2.23/lib/python3.14/site-packages/llama_stack_client/_models.py:672: in _build_discriminated_union_meta
    cast(CachedDiscriminatorType, union).__discriminator__ = details
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; and no __dict__ for setting new attributes
=========================== short test summary info ============================
FAILED tests/test_models.py::test_discriminated_unions_unknown_variant - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_union_case - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_nested_unions - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_nested_discriminated_union - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_with_aliases_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_overlapping_discriminators_invalid_data - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
FAILED tests/test_models.py::test_discriminated_unions_invalid_data_uses_cache - AttributeError: &#x27;typing.Union&#x27; object has no attribute &#x27;__discriminator__&#x27; ...
======================== 8 failed, 246 passed in 5.09s =========================</pre>
