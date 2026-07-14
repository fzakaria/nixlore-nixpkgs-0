From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: 0.4.4 -> 0.4.8
Date: Tue, 14 Jul 2026 06:24:45 +0000
Message-ID: <539683.r4691400567@nixpkgs.nixlore.dev>
In-Reply-To: <539683@nixpkgs.nixlore.dev>
References: <539683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539683#pullrequestreview-4691400567
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, untested. Thank you!

Update: Running `nixpkgs-review pr --post-result 539683`, and it looks like several things are failing to build. Log excerpts:

```log
       > Executing pythonMetadataCheckPhase
       > The 'pypck' derivation has version '0.9.13' but .dist-info/METADATA specifies version '0.dev0'.
       > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
       > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
       For full logs, run:
         nix log /nix/store/pmv98cifp5qya19zg8xf0xjw7ky2zvhf-python3.14-pypck-0.9.13.drv
```

```log
       > contrib/libtests/pnggetset.c:761:4: error: implicit declaration of function 'png_read_end'; did you mean 'png_write_end'? [-Wimplicit-function-declaration]
       >   761 |    png_read_end(png_ptr, NULL);
       >       |    ^~~~~~~~~~~~
       >       |    png_write_end
       > make[1]: *** [Makefile:1338: contrib/libtests/pnggetset.o] Error 1
       > make[1]: Leaving directory '/build/libpng-1.6.58'
       > make: *** [Makefile:941: all] Error 2
       For full logs, run:
         nix log /nix/store/jvyqvwkn82i4lic6pvmf2lqsmcxmlpmb-libpng-apng-1.6.58.drv
```

```log
       > FAILED tornado/test/httputil_test.py::MultipartFormDataTest::test_disposition_param_linear_performance - AssertionError: Disposition param parsing is not linear: d1=0.0004994450137...
       > ========== 1 failed, 1164 passed, 157 skipped, 16 warnings in 26.84s ===========
       For full logs, run:
         nix log /nix/store/vy7jhjsavy16379izsl6n30gq4iil8is-python3.14-tornado-6.5.7.drv
```

```log
       > FAILED tests/test_cli.py::CliInteractionTest::test_get_status - AssertionError: 0 != 1
       > ======================== 1 failed, 56 passed in 30.78s =========================
       For full logs, run:
         nix log /nix/store/7qwkdvivabi8dbk67p09w1712pb8m5b1-python3.14-tololib-1.2.2.drv
```

```log
       > error: command '/nix/store/lsz0fvnsh7n74z48h987mpcxf24nhrrz-gcc-wrapper-15.2.0/bin/g++' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/95s9pwgklcwcswp8d9h7vch08byhigc2-python3.14-pyicu-2.15.3.drv
```

```log
       > /nix/store/k0z7qyk76b6z7p3i7skmkxkw77ccdpww-binutils-2.46/bin/ld.bfd: cannot find main.o: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:227: zsh] Error 1
       > make[1]: Leaving directory '/build/zsh-5.9.1/Src'
       > make: *** [Makefile:73: all] Error 1
       For full logs, run:
         nix log /nix/store/dibgxs6ap4ysaq7i79j9z6vxrd9hp5qy-zsh-5.9.1.drv
```

Wait, surely the Zsh build doesn't depend on Prek?

```log
> E           AssertionError: assert ['on_connect'..._unsubscribe'] == ['on_connect'...n_disconnect']
       > E             
       > E             Right contains one more item: 'on_disconnect'
       > E             Use -v to get more diff
       >
       > tests/test_client.py:867: AssertionError
       > =========================== short test summary info ============================
       > XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight
       > = 5 failed, 156 passed, 1 deselected, 1 xfailed, 11 errors in 137.02s (0:02:17) =
       For full logs, run:
         nix log /nix/store/8xambrfnfbbb781wbyybljd7vdzik2vj-python3.14-paho-mqtt-2.1.0.drv
```

```log
       > error[E0512]: cannot transmute between types of different sizes, or dependently-sized types
       >   --> /build/polars-1.41.2-vendor/source-registry-0/ethnum-1.5.2/src/error.rs:16:14
       >    |
       > 16 |     unsafe { mem::transmute(()) }
       >    |              ^^^^^^^^^^^^^^
       >    |
       >    = note: source type: `()` (0 bits)
       >    = note: target type: `TryFromIntError` (8 bits)
       >
       >    Compiling litrs v1.0.0
       >    Compiling ahash v0.8.12
       >    Compiling unicode-segmentation v1.12.0
       > For more information about this error, try `rustc --explain E0512`.
       > error: could not compile `ethnum` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_BUILD_EXTENSION_MODULE="1" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.14-64bit" PYO3_PYTHON="/nix/store/2j9x3y64f5wjq8h9k6zfmgybqjjya12l-python3-3.14.6/bin/python3.14" PYTHON_SYS_EXECUTABLE="/nix/store/2j9x3y64f5wjq8h9k6zfmgybqjjya12l-python3-3.14.6/bin/python3.14" "cargo" "rustc" "--jobs" "12" "--profile" "release" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/py-polars/runtime/polars-runtime-32/Cargo.toml" "--lib" "--" "-C" "strip=symbols"`
       For full logs, run:
         nix log /nix/store/8c4g1c680css1plk78i0fn6x2kpf1xha-python3.14-polars-1.41.2.drv
```

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
