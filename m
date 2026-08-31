From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build withLua = false
Date: Mon, 31 Aug 2026 12:39:11 +0000
Message-ID: <558289.c5478493771@nixpkgs.nixlore.dev>
In-Reply-To: <558289@nixpkgs.nixlore.dev>
References: <558289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558289#issuecomment-5478493771
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zenmap` on `aarch64-darwin` failed during `installCheckPhase` with the error message below, but it doesn't look like this is related to the changes proposed here.

```
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
        0   CoreFoundation                      0x00000001893491c0 __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x0000000188dd291c objc_exception_throw + 88
        2   CoreFoundation                      0x00000001893490b0 +[NSException exceptionWithName:reason:userInfo:] + 0
        3   AppKit                              0x000000018d6d88d4 __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
        4   libdispatch.dylib                   0x000000018907c4b0 _dispatch_client_callout + 16
        5   libdispatch.dylib                   0x0000000189065630 _dispatch_once_callout + 32
        6   AppKit                              0x000000018d6f7704 +[NSAppearance _aquaAppearance] + 60
        7   AppKit                              0x000000018d6d803c +[NSAppearance appearanceNamed:] + 32
        8   AppKit                              0x000000018d6d7620 -[NSSystemAppearanceProxy init] + 124
        9   AppKit                              0x000000018d6d7594 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
        10  libdispatch.dylib                   0x000000018907c4b0 _dispatch_client_callout + 16
        11  libdispatch.dylib                   0x0000000189065630 _dispatch_once_callout + 32
        12  AppKit                              0x000000018d6d7570 +[NSSystemAppearanceProxy systemProxy] + 60
        13  AppKit                              0x000000018d6d7500 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
        14  AppKit                              0x000000018d6d5298 -[NSApplication init] + 972
        15  AppKit                              0x000000018d6d4d00 +[NSApplication sharedApplication] + 128
        16  libgdk-3.0.dylib                    0x0000000107ab43e8 _gdk_quartz_display_open + 208
        17  libgdk-3.0.dylib                    0x0000000107a7f058 gdk_display_manager_open_display + 456
        18  libgdk-3.0.dylib                    0x0000000107a729b8 gdk_init_check + 84
        19  libffi.7.dylib                      0x000000010095c04c ffi_call_SYSV + 76
        20  libffi.7.dylib                      0x0000000100959c64 ffi_call_int + 1336
        21  _gi.cpython-314-darwin.so           0x0000000100f7129c pygi_invoke_c_callable + 3276
        22  _gi.cpython-314-darwin.so           0x0000000100f72484 pygi_function_cache_invoke + 68
        23  libpython3.14.dylib                 0x00000001010ca724 PyObject_Vectorcall + 88
        24  libpython3.14.dylib                 0x000000010125f480 _PyEval_EvalFrameDefault + 8460
        25  libpython3.14.dylib                 0x000000010125cd2c PyEval_EvalCode + 416
        26  libpython3.14.dylib                 0x00000001012577f4 builtin_exec + 1664
        27  libpython3.14.dylib                 0x0000000101260ad8 _PyEval_EvalFrameDefault + 14180
        28  libpython3.14.dylib                 0x000000010125d05c _PyEval_Vector + 724
        29  libpython3.14.dylib                 0x00000001010cca00 object_vacall + 384
        30  libpython3.14.dylib                 0x00000001010cc748 PyObject_CallMethodObjArgs + 144
        31  libpython3.14.dylib                 0x00000001012ca1d8 import_find_and_load + 792
        32  libpython3.14.dylib                 0x00000001012c9bbc PyImport_ImportModuleLevelObject + 1932
        33  libpython3.14.dylib                 0x0000000101255920 builtin___import__ + 320
        34  libpython3.14.dylib                 0x0000000101260ad8 _PyEval_EvalFrameDefault + 14180
        35  libpython3.14.dylib                 0x000000010125d05c _PyEval_Vector + 724
        36  libpython3.14.dylib                 0x00000001010cca00 object_vacall + 384
        37  libpython3.14.dylib                 0x00000001010cc748 PyObject_CallMethodObjArgs + 144
        38  libpython3.14.dylib                 0x00000001012c9c34 PyImport_ImportModuleLevelObject + 2052
        39  libpython3.14.dylib                 0x0000000101264f2c _PyEval_EvalFrameDefault + 31672
        40  libpython3.14.dylib                 0x000000010125cd2c PyEval_EvalCode + 416
        41  libpython3.14.dylib                 0x00000001012577f4 builtin_exec + 1664
        42  libpython3.14.dylib                 0x0000000101260ad8 _PyEval_EvalFrameDefault + 14180
        43  libpython3.14.dylib                 0x000000010125d05c _PyEval_Vector + 724
        44  libpython3.14.dylib                 0x00000001010cca00 object_vacall + 384
        45  libpython3.14.dylib                 0x00000001010cc748 PyObject_CallMethodObjArgs + 144
        46  libpython3.14.dylib                 0x00000001012ca1d8 import_find_and_load + 792
        47  libpython3.14.dylib                 0x00000001012c9bbc PyImport_ImportModuleLevelObject + 1932
        48  libpython3.14.dylib                 0x0000000101255920 builtin___import__ + 320
        49  libpython3.14.dylib                 0x0000000101260708 _PyEval_EvalFrameDefault + 13204
        50  libpython3.14.dylib                 0x00000001010f5900 gen_send_ex2 + 880
        51  libpython3.14.dylib                 0x00000001010f3410 gen_iternext + 52
        52  libpython3.14.dylib                 0x0000000101114290 list_extend_iter_lock_held + 316
        53  libpython3.14.dylib                 0x00000001011129b4 list_vectorcall + 460
        54  libpython3.14.dylib                 0x00000001010ca724 PyObject_Vectorcall + 88
        55  libpython3.14.dylib                 0x000000010125f480 _PyEval_EvalFrameDefault + 8460
        56  libpython3.14.dylib                 0x000000010125cd2c PyEval_EvalCode + 416
        57  libpython3.14.dylib                 0x000000010130bcd4 run_mod + 1176
        58  libpython3.14.dylib                 0x00000001013070c4 _PyRun_SimpleFile + 1548
        59  libpython3.14.dylib                 0x00000001013066c0 _PyRun_AnyFile + 252
        60  libpython3.14.dylib                 0x00000001013442e8 pymain_run_file + 340
        61  libpython3.14.dylib                 0x0000000101343660 Py_RunMain + 1884
        62  libpython3.14.dylib                 0x0000000101343d78 pymain_main + 952
        63  libpython3.14.dylib                 0x0000000101343e84 Py_BytesMain + 60
        64  dyld                                0x0000000188e5fe00 start + 6992
)
libc++abi: terminating due to uncaught exception of type NSException
```
