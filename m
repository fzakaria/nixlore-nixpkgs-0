From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Mon, 22 Sep 2025 08:37:04 +0000
Message-ID: <445168.c3317579589@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3317579589
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445168`
Commit: [`a261e05e757e079540425ee73bea482c367f5250`](https://github.com/NixOS/nixpkgs/commit/a261e05e757e079540425ee73bea482c367f5250) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a261e05e757e079540425ee73bea482c367f5250..pull/445168/head))
Merge: [`a8c3101c07dafc132207e5726c1b84d92565aa27`](https://github.com/NixOS/nixpkgs/commit/a8c3101c07dafc132207e5726c1b84d92565aa27)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17908917167

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cargo-deb
- sslmate-agent

  :white_check_mark: 13 packages built:

- apkg
- apkg.dist
- bdf2psf
- cozette
- debian-devscripts
- dpkg
- git-buildpackage
- git-buildpackage.dist
- gohufont
- kochi-substitute
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- uw-ttyp0

---

Error logs: `x86_64-darwin`

cargo-deb
<pre>warning: strip didn&#x27;t support additional arguments: /nix/store/fk99cziyah7im2bahq2gw71cj90hwcq6-clang-wrapper-19.1.7/bin/strip: exit status: 1
         note: Target-specific strip commands are configured in /nix/build/nix-9290-3434906114/.cargo/config.toml: `[target.x86_64-apple-darwin] strip = { path = &quot;/nix/store/fk99cziyah7im2bahq2gw71cj90hwcq6-clang-wrapper-19.1.7/bin/strip&quot; }`
         note: You can add `[profile.release] strip=true` or run with --no-strip
error: unable to read asset to add to archive: /nix/build/nix-9290-3434906114/.tmp0GZL8O/x86_64-apple-darwin/release/libtest2lib.so
  cause: No such file or directory (os error 2)

thread &#x27;no_symbols_for_dbgsym&#x27; panicked at tests/command.rs:101:21:
Cmd failed: exit status: 1 cd &quot;/nix/build/nix-9290-3434906114/source/tests/test-workspace/test-ws2&quot; &amp;&amp; CARGO_BUILD_BUILD_DIR=&quot;/nix/build/nix-9290-3434906114/.tmp0GZL8O/build-tmp&quot; CARGO_TARGET_DIR=&quot;/nix/build/nix-9290-3434906114/.tmp0GZL8O&quot; &quot;/nix/build/nix-9290-3434906114/source/target/x86_64-apple-darwin/release/cargo-deb&quot; &quot;--dbgsym&quot; &quot;--override-debug=none&quot; &quot;--fast&quot;
/nix/build/nix-9290-3434906114/.tmp0GZL8O

failures:
    no_dbgsym
    no_dbgsym_strip
    no_symbols_for_dbgsym

test result: FAILED. 2 passed; 3 failed; 0 ignored; 0 measured; 12 filtered out; finished in 14.21s

error: test failed, to rerun pass `--test command`</pre>

sslmate-agent
<pre>  File &quot;/nix/store/z43b3g5mg3zbkq8gca5gkrbmi54lz4g2-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0my3611ibn2ps837miaz8iicnjcp7qyq-python3-3.13.7/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/z43b3g5mg3zbkq8gca5gkrbmi54lz4g2-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/j4sv2czkgbvqrm84li1i362jma50c24p-python3-3.13.7-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/j4sv2czkgbvqrm84li1i362jma50c24p-python3-3.13.7-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j4sv2czkgbvqrm84li1i362jma50c24p-python3-3.13.7-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j4sv2czkgbvqrm84li1i362jma50c24p-python3-3.13.7-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cargo-deb
- sslmate-agent

  :white_check_mark: 13 packages built:

- apkg
- apkg.dist
- bdf2psf
- cozette
- debian-devscripts
- dpkg
- git-buildpackage
- git-buildpackage.dist
- gohufont
- kochi-substitute
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- uw-ttyp0

---

Error logs: `aarch64-darwin`

cargo-deb
<pre>warning: strip didn&#x27;t support additional arguments: /nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/strip: exit status: 1
         note: Target-specific strip commands are configured in /nix/build/nix-22106-543189885/.cargo/config.toml: `[target.aarch64-apple-darwin] strip = { path = &quot;/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/strip&quot; }`
         note: You can add `[profile.release] strip=true` or run with --no-strip
error: unable to read asset to add to archive: /nix/build/nix-22106-543189885/.tmp1YsQ9R/aarch64-apple-darwin/release/libtest2lib.so
  cause: No such file or directory (os error 2)

thread &#x27;no_symbols_for_dbgsym&#x27; panicked at tests/command.rs:101:21:
Cmd failed: exit status: 1 cd &quot;/nix/build/nix-22106-543189885/source/tests/test-workspace/test-ws2&quot; &amp;&amp; CARGO_BUILD_BUILD_DIR=&quot;/nix/build/nix-22106-543189885/.tmp1YsQ9R/build-tmp&quot; CARGO_TARGET_DIR=&quot;/nix/build/nix-22106-543189885/.tmp1YsQ9R&quot; &quot;/nix/build/nix-22106-543189885/source/target/aarch64-apple-darwin/release/cargo-deb&quot; &quot;--dbgsym&quot; &quot;--override-debug=none&quot; &quot;--fast&quot;
/nix/build/nix-22106-543189885/.tmp1YsQ9R

failures:
    no_dbgsym
    no_dbgsym_strip
    no_symbols_for_dbgsym

test result: FAILED. 2 passed; 3 failed; 0 ignored; 0 measured; 12 filtered out; finished in 1.73s

error: test failed, to rerun pass `--test command`</pre>

sslmate-agent
<pre>  File &quot;/nix/store/r8vk3p13rirgq1y6lwmiznz4a2ach3pl-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/r8vk3p13rirgq1y6lwmiznz4a2ach3pl-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/y429lkigfxc1djbkvza0xadvarb018y0-python3-3.13.7-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/y429lkigfxc1djbkvza0xadvarb018y0-python3-3.13.7-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y429lkigfxc1djbkvza0xadvarb018y0-python3-3.13.7-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y429lkigfxc1djbkvza0xadvarb018y0-python3-3.13.7-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
