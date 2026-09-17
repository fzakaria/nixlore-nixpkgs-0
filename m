From: "GearKite" <GearKite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etesync-dav: crash when syncing on Python 3.14
Date: Thu, 17 Sep 2026 05:53:12 +0000
Message-ID: <564114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564114
X-GitHub-Login: GearKite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

etesync-dav crashes when attempting to sync calendars.

Seems to be related to https://github.com/etesync/etebase-py/issues/60

### Steps to reproduce

1. Run etesync-dav
2. Login
3. Attempt to sync a calendar

### Expected behaviour

etesync-dav should sync the calendar without a segmentation fault

### Screenshots

_No response_

### Relevant log output

```console
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Logging level set to: 'INFO'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Logging of backtrace is disabled in this loglevel
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Logging level set to: 'INFO'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Loaded default config
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Loaded arguments
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Starting Radicale
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth type is 'radicale.auth.htpasswd'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.strip_domain: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.lc_username: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.uc_username: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.urldecode_username: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.delay: 1.000000 seconds
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth.cache_logins: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth htpasswd file: '/home/user/.local/share/etesync-dav/htpaswd'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth htpasswd file encoding: 'utf-8'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth htpasswd cache: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] auth htpasswd encryption is 'radicale.auth.htpasswd_encryption.plain'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Read content of htpasswd file start: '/home/user/.local/share/etesync-dav/htpaswd'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Read content of htpasswd file done: '/home/user/.local/share/etesync-dav/htpaswd' (entries: 1, duplicates: 0, errors: 0)
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] No user groups lookup method is selected
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] group type is 'radicale.group.none'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] storage type is 'etesync_dav.radicale.storage'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] rights type is 'etesync_dav.radicale.rights'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] web type is 'etesync_dav.radicale.web'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing type is 'radicale.sharing.none'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] rights type is 'etesync_dav.radicale.rights'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] storage type is 'etesync_dav.radicale.storage'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] No user groups lookup method is selected
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] group type is 'radicale.group.none'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.collection_by_map  : False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.collection_by_token: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.permit_create_token: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.permit_create_map  : False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.default_permissions_create_token: 'rp'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.default_permissions_create_map  : 'r'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.permit_properties_overlay: False
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.enforce_properties_overlay: True
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.conversion_bday_summary_template: '[{n:f} {n:g}|{fn}|{nickname}] ({year}) (BDAY)'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.conversion_bday_description_template: 'BDAY={year}-{month}-{day}'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.conversion_bday_alarm_trigger_template: ''
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.conversion_bday_categories: 'Birthday'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.conversion_bday_age_max: 99
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing.database_type: none
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] sharing disabled as no feature is enabled
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] hook type is 'radicale.hook.none'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] delay_on_error set to: 1.000 seconds
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] max_content_length set to: 100000000 bytes (95.4 Mbytes)
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] max_resource_size set to: 10000000 bytes (9.5 Mbytes)
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] max_vevent_rrule_occurrence set to: 10000
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] log bad put request content: False
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] log request  header  on notice condition: {}
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] log request  content on notice condition: {}
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] log response header  on notice condition: {}
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] log response content on notice condition: {}
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Default script name to strip from URI if called by reverse proxy is taken from HTTP_X_SCRIPT_NAME or SCRIPT_NAME
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] permit delete of collection: True
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] permit overwrite of collection: True
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] strict preconditions check: False
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] validate user value: 'no-unicode' (enforced by limited support of collection storage)
Sep 17 07:37:44 host radicale[521668]: [521668] [NOTICE] validate path value: 'no-unicode' (enforced by limited support of collection storage)
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] profiling: 'none'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Listening on '[127.0.0.1]:37358'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Listening on '[::1]:37358'
Sep 17 07:37:44 host radicale[521668]: [521668] [INFO] Radicale server ready
Sep 17 08:00:28 host radicale[521668]: [521668/Thread-1 (process_request_thread)] [INFO] PROPFIND request for '/user/***/' with depth '0' received from ::1 using 'Mozilla/5.0 (X11; Linux x86_64; rv:155.0) Gecko/20100101 Thunderbird/155.0'
Sep 17 08:00:28 host radicale[521668]: [521668/Thread-1 (process_request_thread)] [INFO] Successful login: 'user' (htpasswd)
Sep 17 08:00:28 host systemd-coredump[541258]: [🡕] Process 521668 (.etesync-dav-wr) of user 1000 dumped core.

                                                Module ada92cb5d92a588d1b93__mypyc.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module cd.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module _bcrypt.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module _cffi_backend.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module _rust.abi3.so without build-id.
                                                Module libmpdec.so.4 without build-id.
                                                Module etebase_python.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module _cmsgpack.cpython-314-x86_64-linux-gnu.so without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Module liblzma.so.5 without build-id.
                                                Module libbz2.so.1 without build-id.
                                                Module libexpat.so.1 without build-id.
                                                Module libz.so.1 without build-id.
                                                Module libgcc_s.so.1 without build-id.
                                                Stack trace of thread 541256:
                                                #0  0x00007f4823a8b49c _RNvNtCs5GKXuZuHQck_7cpython8argparse10parse_args (etebase_python.cpython-314-x86_64-linux-gnu.so + 0x28b49c)
                                                #1  0x00007f4823860ff3 _RINvNtCs5GKXuZuHQck_7cpython8function15handle_callbackNCNvNvNvMs8_NtCsgma2svHLiKA_14etebase_python9py_clientNtB12_6Client15create_instance4init18wrap_static_method0B1I_NtB2_25PyObjectCallbackConverterEB14_ (etebase_python.cpython-314-x86_64-linux-gnu.so + 0x60ff3)
                                                #2  0x00007f48238b30c9 _RNvNvNvMs8_NtCsgma2svHLiKA_14etebase_python9py_clientNtB9_6Client15create_instance4init18wrap_static_method (etebase_python.cpython-314-x86_64-linux-gnu.so + 0xb30c9)
                                                #3  0x00007f4825f90773 cfunction_call.lto_priv.0 (libpython3.14.so.1.0 + 0x190773)
                                                #4  0x00007f4825f0e4cc _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10e4cc)
                                                #5  0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #6  0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #7  0x00007f4825f0e842 _PyObject_VectorcallDictTstate (libpython3.14.so.1.0 + 0x10e842)
                                                #8  0x00007f4825fee62e slot_tp_init.lto_priv.0 (libpython3.14.so.1.0 + 0x1ee62e)
                                                #9  0x00007f4825fd2707 type_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1d2707)
                                                #10 0x00007f4825f0e4cc _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10e4cc)
                                                #11 0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #12 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #13 0x00007f4825f0e842 _PyObject_VectorcallDictTstate (libpython3.14.so.1.0 + 0x10e842)
                                                #14 0x00007f4825fee62e slot_tp_init.lto_priv.0 (libpython3.14.so.1.0 + 0x1ee62e)
                                                #15 0x00007f4825fd2707 type_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1d2707)
                                                #16 0x00007f4825f0e4cc _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10e4cc)
                                                #17 0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #18 0x00007f4825f34fe5 gen_iternext.lto_priv.0 (libpython3.14.so.1.0 + 0x134fe5)
                                                #19 0x00007f48260a69bd builtin_next.lto_priv.0 (libpython3.14.so.1.0 + 0x2a69bd)
                                                #20 0x00007f48260b1681 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1681)
                                                #21 0x00007f4825f34fe5 gen_iternext.lto_priv.0 (libpython3.14.so.1.0 + 0x134fe5)
                                                #22 0x00007f48260a69bd builtin_next.lto_priv.0 (libpython3.14.so.1.0 + 0x2a69bd)
                                                #23 0x00007f48260b1681 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1681)
                                                #24 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #25 0x00007f4825f0e842 _PyObject_VectorcallDictTstate (libpython3.14.so.1.0 + 0x10e842)
                                                #26 0x00007f4825fee94e slot_tp_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1ee94e)
                                                #27 0x00007f4825f0e4cc _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10e4cc)
                                                #28 0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #29 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #30 0x00007f4825f0e842 _PyObject_VectorcallDictTstate (libpython3.14.so.1.0 + 0x10e842)
                                                #31 0x00007f4825fee62e slot_tp_init.lto_priv.0 (libpython3.14.so.1.0 + 0x1ee62e)
                                                #32 0x00007f4825fd2707 type_call.lto_priv.0 (libpython3.14.so.1.0 + 0x1d2707)
                                                #33 0x00007f4825f0e4cc _PyObject_MakeTpCall (libpython3.14.so.1.0 + 0x10e4cc)
                                                #34 0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #35 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #36 0x00007f4825f10a8b method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x110a8b)
                                                #37 0x00007f48260b0f09 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b0f09)
                                                #38 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #39 0x00007f4825f10bdb method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x110bdb)
                                                #40 0x00007f48260e5952 context_run.lto_priv.0 (libpython3.14.so.1.0 + 0x2e5952)
                                                #41 0x00007f4825f0ec49 PyObject_Vectorcall (libpython3.14.so.1.0 + 0x10ec49)
                                                #42 0x00007f48260b1128 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1128)
                                                #43 0x00007f48260be0a7 _PyEval_Vector (libpython3.14.so.1.0 + 0x2be0a7)
                                                #44 0x00007f4825f10bdb method_vectorcall.lto_priv.0 (libpython3.14.so.1.0 + 0x110bdb)
                                                #45 0x00007f482623bd3b thread_run (libpython3.14.so.1.0 + 0x43bd3b)
                                                #46 0x00007f482617c3ea pythread_wrapper (libpython3.14.so.1.0 + 0x37c3ea)
                                                #47 0x00007f4825a9ce73 start_thread (libc.so.6 + 0x9ce73)
                                                #48 0x00007f4825b242bc __clone3 (libc.so.6 + 0x1242bc)

                                                Stack trace of thread 521668:
                                                #0  0x00007f4825aa5a22 __syscall_cancel_arch (libc.so.6 + 0xa5a22)
                                                #1  0x00007f4825a9912c __internal_syscall_cancel (libc.so.6 + 0x9912c)
                                                #2  0x00007f4825a991a4 __syscall_cancel (libc.so.6 + 0x991a4)
                                                #3  0x00007f4825b2191a __select (libc.so.6 + 0x12191a)
                                                #4  0x00007f4823e94ba6 select_select_impl.isra.0 (select.cpython-314-x86_64-linux-gnu.so + 0x3ba6)
                                                #5  0x00007f48260b1681 _PyEval_EvalFrameDefault (libpython3.14.so.1.0 + 0x2b1681)
                                                #6  0x00007f48260be775 _PyEval_Vector.constprop.0 (libpython3.14.so.1.0 + 0x2be775)
                                                #7  0x00007f48260a81a9 PyEval_EvalCode (libpython3.14.so.1.0 + 0x2a81a9)
                                                #8  0x00007f4826160bb7 run_mod.lto_priv.0 (libpython3.14.so.1.0 + 0x360bb7)
                                                #9  0x00007f482616333a _PyRun_SimpleFile (libpython3.14.so.1.0 + 0x36333a)
                                                #10 0x00007f4826163b11 _PyRun_AnyFile (libpython3.14.so.1.0 + 0x363b11)
                                                #11 0x00007f482619f1d4 Py_RunMain (libpython3.14.so.1.0 + 0x39f1d4)
                                                #12 0x00007f482619f9b3 Py_BytesMain (libpython3.14.so.1.0 + 0x39f9b3)
                                                #13 0x00007f4825a2b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                #14 0x00007f4825a2b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                #15 0x0000594b5f37a085 _start (python3.14 + 0x1085)
                                                ELF object binary architecture: AMD x86-64
```

### Additional context

A temporary workaround is to replace the python3 packages, which fixes the calendar sync, but seems to break the web interface:
```nix
pkgs.etesync-dav.override { python3Packages = pkgs.python313Packages; };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11.20260910.8ce4ef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source`

### Notify maintainers

@Valodim 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564114
