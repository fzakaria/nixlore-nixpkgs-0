From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.minify-html (aarch64-darwin)
Date: Mon, 13 Jul 2026 00:35:07 +0000
Message-ID: <541257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541257
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A python313Packages.minify-html` (or python314Packages) on aarch64-darwin at 310b8cc6a56ae64cbe3eeca832d757851e0b4776.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336995805

### Relevant log output
```console
error: linking with `/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/nix/var/nix/builds/nix-57821-2247908658/minify_html-0.18.1/target/aarch64-apple-darwin/release/deps/rustc8OTCkt/list" "<1 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-*.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-57821-2247908658/minify_html-0.18.1/target/aarch64-apple-darwin/release/deps/libminify_html.dylib" "-Wl,-dead_strip" "-dynamiclib" "-nodefaultlibs" "-Wl,-install_name,@rpath/minify_html.cpython-313-darwin.so"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Undefined symbols for architecture arm64:
            "_PyBool_Type", referenced from:
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyBytes_AsString", referenced from:
                pyo3::types::string::_$LT$impl$u20$pyo3..instance..Borrowed$LT$pyo3..types..string..PyString$GT$$GT$::to_string_lossy::hbb5cd21f4ce52c17 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyBytes_Size", referenced from:
                pyo3::types::string::_$LT$impl$u20$pyo3..instance..Borrowed$LT$pyo3..types..string..PyString$GT$$GT$::to_string_lossy::hbb5cd21f4ce52c17 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyCMethod_New", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_GetRaisedException", referenced from:
                pyo3::err::PyErr::take::hf3c2289a8e5b3933 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                std::sync::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::hc3db0f16ada6f133 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_GivenExceptionMatches", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_NewExceptionWithDoc", referenced from:
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::h98e2b6a195925ca5 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_Print", referenced from:
                pyo3::err::panic_after_error::h41733bca8772d21f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_PrintEx", referenced from:
                pyo3::err::PyErr::print_panic_and_unwind::h2c1ee0574c8fe41d in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_SetObject", referenced from:
                pyo3::err::err_state::raise_lazy::h68451ba7c9f892ed in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_SetRaisedException", referenced from:
                pyo3::err::err_state::PyErrState::restore::h6d48075e1d557fde in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_SetString", referenced from:
                pyo3::err::err_state::raise_lazy::h68451ba7c9f892ed in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyErr_WriteUnraisable", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::instance::python_format::h2bce61722b272cbd in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyEval_RestoreThread", referenced from:
                pyo3::sync::once_lock::init_once_cell_py_attached::h03695be7c99abd9d in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                once_cell::imp::OnceCell$LT$T$GT$::initialize::hb845936ceacb9ec9 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ptr::drop_in_place$LT$core..option..Option$LT$once_cell..sync..OnceCell$LT$pyo3..instance..Py$LT$pyo3..types..typeobject..PyType$GT$$GT$..get_or_init$LT$pyo3..sync..once_lock..init_once_cell_py_attached$LT$pyo3..panic..PanicException..type_object_raw..$u7b$$u7b$closure$u7d$$u7d$$C$pyo3..instance..Py$LT$pyo3..types..typeobject..PyType$GT$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$$GT$::h6f1d57a1be6c670f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::h98e2b6a195925ca5 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::err::err_state::PyErrState::make_normalized::h820f76a32582a3cc in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::sync::once_lock::init_once_cell_py_attached::h883b74aafaa5e561 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                once_cell::imp::OnceCell$LT$T$GT$::initialize::h055993372f1b4125 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                ...
            "_PyEval_SaveThread", referenced from:
                pyo3::sync::once_lock::init_once_cell_py_attached::h03695be7c99abd9d in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::err::err_state::PyErrState::make_normalized::h820f76a32582a3cc in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::sync::once_lock::init_once_cell_py_attached::h883b74aafaa5e561 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::sync::once_lock::try_init_once_cell_py_attached::hf1878cfbcb10851d in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyExc_AttributeError", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyExc_BaseException", referenced from:
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::h98e2b6a195925ca5 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyExc_ImportError", referenced from:
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hd9231ab571426c8b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyExc_SystemError", referenced from:
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hee8d8e7e402bb41b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyExc_TypeError", referenced from:
                pyo3::err::err_state::raise_lazy::h68451ba7c9f892ed in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h42ebd4b357cc58e8 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hd3ab6810efd07621 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyException_GetCause", referenced from:
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyException_GetTraceback", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyException_SetCause", referenced from:
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyException_SetTraceback", referenced from:
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyGILState_Ensure", referenced from:
                pyo3::internal::state::AttachGuard::do_attach_unchecked::h13687046e2245a67 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyGILState_Release", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                std::sync::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::hc3db0f16ada6f133 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyImport_Import", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyInterpreterState_Get", referenced from:
                _PyInit_minify_html in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyInterpreterState_GetID", referenced from:
                _PyInit_minify_html in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyList_Append", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyList_New", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyList_Type", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyModule_Create2", referenced from:
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::hf567a1ea62f7e34d in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyModule_GetNameObject", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyObject_CallNoArgs", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyObject_GetAttr", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyObject_Repr", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..instance..Bound$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h96d6105f6732cfa3 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyObject_SetAttr", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyObject_Str", referenced from:
                _$LT$pyo3..instance..Bound$LT$pyo3..types..any..PyAny$GT$$u20$as$u20$pyo3..types..any..PyAnyMethods$GT$::str::h5c23e92dce052365 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..instance..Bound$LT$T$GT$$u20$as$u20$core..fmt..Display$GT$::fmt::h33974f0d1a457454 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..err..cast_error..DisplayClassInfo$u20$as$u20$core..fmt..Display$GT$::fmt::h80153b3f4f97d7f6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h67374a0070955292 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyTraceBack_Print", referenced from:
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyTuple_New", referenced from:
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h83b6e9aea6318115 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hda10f8b71ff5b313 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyTuple_Type", referenced from:
                _$LT$pyo3..err..cast_error..DisplayClassInfo$u20$as$u20$core..fmt..Display$GT$::fmt::h80153b3f4f97d7f6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyType_GetModuleName", referenced from:
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyType_GetName", referenced from:
                pyo3::instance::python_format::h2bce61722b272cbd in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyType_GetQualName", referenced from:
                _$LT$pyo3..err..cast_error..DisplayDowncastError$u20$as$u20$core..fmt..Display$GT$::fmt::hd4849403fabdc646 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..err..cast_error..DisplayClassInfo$u20$as$u20$core..fmt..Display$GT$::fmt::h80153b3f4f97d7f6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyType_Type", referenced from:
                _$LT$pyo3..err..cast_error..DisplayClassInfo$u20$as$u20$core..fmt..Display$GT$::fmt::h80153b3f4f97d7f6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyUnicode_AsEncodedString", referenced from:
                pyo3::types::string::_$LT$impl$u20$pyo3..instance..Borrowed$LT$pyo3..types..string..PyString$GT$$GT$::to_string_lossy::hbb5cd21f4ce52c17 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyUnicode_AsUTF8AndSize", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify..MakeDef$GT$::_PYO3_DEF::trampoline::hff1eed897e6d1c6b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::types::string::_$LT$impl$u20$pyo3..instance..Borrowed$LT$pyo3..types..string..PyString$GT$$GT$::to_string_lossy::hbb5cd21f4ce52c17 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::types::string::_$LT$impl$u20$pyo3..instance..Borrowed$LT$pyo3..types..string..PyString$GT$$GT$::to_str::h5a18ad5962e9bf64 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyUnicode_EqualToUTF8AndSize", referenced from:
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyUnicode_FromStringAndSize", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify..MakeDef$GT$::_PYO3_DEF::trampoline::hff1eed897e6d1c6b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hee8d8e7e402bb41b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h42ebd4b357cc58e8 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::hc94716b27deab834 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hd3ab6810efd07621 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hd9231ab571426c8b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::h83b6e9aea6318115 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                ...
            "_PyUnicode_InternInPlace", referenced from:
                once_cell::imp::OnceCell$LT$T$GT$::initialize::_$u7b$$u7b$closure$u7d$$u7d$::hc94716b27deab834 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_PyUnicode_Type", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify..MakeDef$GT$::_PYO3_DEF::trampoline::hff1eed897e6d1c6b in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                _$LT$pyo3..err..PyErr$u20$as$u20$core..fmt..Debug$GT$::fmt::h9124098b39be80d6 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::err::cast_error::_$LT$impl$u20$core..convert..From$LT$pyo3..err..cast_error..CastError$GT$$u20$for$u20$pyo3..err..PyErr$GT$::from::hf4a29b14cf52e187 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_Py_IsFinalizing", referenced from:
                pyo3::internal::state::AttachGuard::attach::h4ed5d2dac0b7881f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "_Py_IsInitialized", referenced from:
                pyo3::internal::state::AttachGuard::attach::h4ed5d2dac0b7881f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d$::hf16053760e6bc1d3 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                std::sync::once::Once::call_once_force::_$u7b$$u7b$closure$u7d$$u7d$::h2000eeda955549bc in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "__Py_Dealloc", referenced from:
                minify_html::_$LT$impl$u20$minify_html..minify_html..MakeDef$GT$::make_def::__pyo3_pymodule::hf8a1fb654be2b9db in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ptr::drop_in_place$LT$core..cell..UnsafeCell$LT$core..option..Option$LT$pyo3..err..err_state..PyErrStateInner$GT$$GT$$GT$::ha2169851a1194163 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::err::PyErr::take::hf3c2289a8e5b3933 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ptr::drop_in_place$LT$pyo3..instance..Py$LT$pyo3..types..any..PyAny$GT$$GT$::h1a7bd24db98c0410 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ptr::drop_in_place$LT$pyo3..err..err_state..PyErrState$GT$::h4d63a7ead1310c31 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                pyo3::err::PyErr::take::_$u7b$$u7b$closure$u7d$$u7d$::h7300bf27f0c2e303 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                core::ptr::drop_in_place$LT$pyo3..err..err_state..PyErrStateNormalized$GT$::h6df413237ce7f1a7 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
                ...
            "__Py_NoneStruct", referenced from:
                pyo3::impl_::extract_argument::argument_extraction_error::hf1e61cad60563a0f in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
            "__Py_TrueStruct", referenced from:
                pyo3::types::boolobject::_$LT$impl$u20$pyo3..conversion..FromPyObject$u20$for$u20$bool$GT$::extract::h114b1ef9c773e575 in minify_html.minify_html.19a41a94489e2d83-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `minify_html` (lib) due to 1 previous error
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_BUILD_EXTENSION_MODULE="1" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/wi05rmjvzqahhd3xpa3vb4wjwzvb82qa-python3-3.13.14/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/wi05rmjvzqahhd3xpa3vb4wjwzvb82qa-python3-3.13.14/bin/python3.13" "cargo" "rustc" "--jobs" "8" "--profile" "release" "--target" "aarch64-apple-darwin" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/nix/var/nix/builds/nix-57821-2247908658/minify_html-0.18.1/minify-html-python/Cargo.toml" "--lib" "--" "-C" "link-args=-Wl,-install_name,@rpath/minify_html.cpython-313-darwin.so" "-C" "strip=symbols"`
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/k4p433jgycprmllg0zhqrgmf7p6w5m5p-source`

### Notify maintainers

@DutchGerman @friedow

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541257
