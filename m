From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix build on Darwin with newer clang
Date: Mon, 20 Apr 2026 20:38:49 +0000
Message-ID: <508837.c4284126121@nixpkgs.nixlore.dev>
In-Reply-To: <508837@nixpkgs.nixlore.dev>
References: <508837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508837#issuecomment-4284126121
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508837`
Commit: `65c38847368519e9152178b5e6da3f3f64624232`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python313Packages.pysmbc
- python313Packages.pysmbc.dist
- python314Packages.pysmbc
- python314Packages.pysmbc.dist
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- termscp

  :white_check_mark: 14 packages built:

- enum4linux
- enum4linux-ng
- enum4linux-ng.dist
- legba
- php82Extensions.smbclient
- php83Extensions.smbclient
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85Extensions.smbclient
- qemu_full
- qemu_full.doc
- samba (samba4)
- samba.dev (samba4.dev)
- samba.man (samba4.man)
- thc-hydra

---

Error logs: `aarch64-darwin`

python313Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/laghj22qdlipxcifkq9vy6v5ndcqyhjw-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/laghj22qdlipxcifkq9vy6v5ndcqyhjw-python3.13-pysmbc-1.0.25.1/lib/python3.13/site-packages/_smbc.cpython-313-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;77509F5D-E30F-3B17-B3AF-8AFB2DE7BF52&gt; /nix/store/1zn2yslymv6xzj172lww2whq9q42nb03-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

python314Packages.pysmbc
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/rz8v27aqah12zjfndrfapds92l8v3qh1-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/smbc/__init__.py&quot;, line 2, in &lt;module&gt;
    from _smbc import *
ImportError: dlopen(/nix/store/rz8v27aqah12zjfndrfapds92l8v3qh1-python3.14-pysmbc-1.0.25.1/lib/python3.14/site-packages/_smbc.cpython-314-darwin.so, 0x0002): Library not loaded: /nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;77509F5D-E30F-3B17-B3AF-8AFB2DE7BF52&gt; /nix/store/1zn2yslymv6xzj172lww2whq9q42nb03-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file)</pre>

sambaFull
<pre> 1400 |                                                         pub_keys.len + 1,
      |                                                         ~~~~~~~~~~~~~~~~~
 1401 |                                                         sizeof(pub_key));
      |                                                         ~~~~~~~~~~~~~~~~
2 errors generated.

../../source4/librpc/rpc/pyrpc_util.c:94:2: warning: &#x27;dcerpc_binding_handle_set_sync_ev&#x27; is deprecated [-Wdeprecated-declarations]
   94 |         dcerpc_binding_handle_set_sync_ev(*binding_handle, event_ctx);
      |         ^
../../source4/../librpc/rpc/rpc_common.h:257:1: note: &#x27;dcerpc_binding_handle_set_sync_ev&#x27; has been explicitly marked deprecated here
  257 | _DEPRECATED_ void dcerpc_binding_handle_set_sync_ev(struct dcerpc_binding_handle *h,
      | ^
../../lib/replace/../replace/replace.h:465:38: note: expanded from macro &#x27;_DEPRECATED_&#x27;
  465 | #define _DEPRECATED_ __attribute__ ((deprecated))
      |                                      ^
1 warning generated.

Waf: Leaving directory `/nix/var/nix/builds/nix-86512-836646368/samba-4.23.5/bin/default&#x27;
Build failed
 -&gt; task in &#x27;db-glue.objlist&#x27; failed with exit status 1 (run with -v to display more information)</pre>

termscp
<pre>warning: termscp@1.0.0: could not find repository at &#x27;/nix/var/nix/builds/nix-86512-836646382/source&#x27;; class=Repository (6); code=NotFound (-3)
warning: termscp@1.0.0: VERGEN_GIT_BRANCH set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_COUNT set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_DATE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_MESSAGE set to default
warning: termscp@1.0.0: VERGEN_GIT_COMMIT_TIMESTAMP set to default
warning: termscp@1.0.0: VERGEN_GIT_DESCRIBE set to default
warning: termscp@1.0.0: VERGEN_GIT_SHA set to default
warning: termscp@1.0.0: VERGEN_GIT_DIRTY set to default
    Finished `release` profile [optimized] target(s) in 36.17s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/termscp-a52b5a3a75153987)
dyld[69785]: Library not loaded: /nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib
  Referenced from: &lt;77509F5D-E30F-3B17-B3AF-8AFB2DE7BF52&gt; /nix/store/1zn2yslymv6xzj172lww2whq9q42nb03-samba-4.23.5/lib/libsmbclient.0.8.1.dylib
  Reason: tried: &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/System/Volumes/Preboot/Cryptexes/OS/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646369/samba-4.23.5/bin/default/lib/replace/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/build/aws-lc-sys-c110a2c29baab41a/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-ed237fa200c8870c/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/build/ring-0b7d1d8c733eb4aa/out/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/deps/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/nix/store/4dk199qwdql4xzqq4b32snka7sn83s52-rustc-1.94.0/lib/rustlib/aarch64-apple-darwin/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/homeless-shelter/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/local/lib/libreplace-private-samba.dylib&#x27; (no such file), &#x27;/usr/lib/libreplace-private-samba.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin termscp`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-86512-836646382/source/target/aarch64-apple-darwin/release/deps/termscp-a52b5a3a75153987 &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_one_bookmark_and_one_remote_with_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_bookmarks_and_local_dir&#x27; &#x27;--skip=cli::remote::test::test_should_make_remote_args_from_two_remotes_and_local_dir&#x27; &#x27;--skip=system::auto_update::test::test_should_check_whether_github_api_is_reachable&#x27; &#x27;--skip=system::environment::tests::test_system_environment_get_config_dir_err&#x27; &#x27;--skip=system::watcher::test::should_poll_file_removed&#x27; &#x27;--skip=system::watcher::test::should_poll_file_update&#x27; &#x27;--skip=system::watcher::test::should_poll_nothing&#x27;` (signal: 6, SIGABRT: process abort signal)</pre>
