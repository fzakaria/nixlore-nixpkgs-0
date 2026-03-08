From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.23.5 -> 1.23.6
Date: Sun, 08 Mar 2026 22:15:13 +0000
Message-ID: <498019.c4020132011@nixpkgs.nixlore.dev>
In-Reply-To: <498019@nixpkgs.nixlore.dev>
References: <498019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498019#issuecomment-4020132011
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498019`
Commit: `e1c1d7f0adaf3f981eee4c56a9e8ea3351553028`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- cargo-deb
- silverfort-client
- sslmate-agent
- tests.auto-patchelf-structured-log
- z-library-desktop

  :white_check_mark: 11 packages built:

- apkg
- apkg.dist
- bdf2psf
- cozette
- debian-devscripts
- dpkg
- git-buildpackage
- git-buildpackage.dist
- gohufont
- perlPackages.pacup (perl5Packages.pacup)
- uw-ttyp0

---

Error logs: `aarch64-darwin`

cargo-deb
<pre>         note: Target-specific strip commands are configured in /nix/var/nix/builds/nix-70602-3528800371/.cargo/config.toml: `[target.aarch64-apple-darwin] strip = { path = &quot;/nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/bin/strip&quot; }`
         note: You can add `[profile.release] strip=true` or run with --no-strip
error: Unable to read asset to add to archive: /nix/var/nix/builds/nix-70602-3528800371/.tmpFY4D5e/aarch64-apple-darwin/release/libtest2lib.so
note: &#x27;/nix/var/nix/builds/nix-70602-3528800371/.tmpFY4D5e/aarch64-apple-darwin/release&#x27; exists
  cause: No such file or directory (os error 2)

thread &#x27;no_dbgsym&#x27; (57809336) panicked at tests/command.rs:89:21:
Cmd failed: exit status: 1 cd &quot;/nix/var/nix/builds/nix-70602-3528800371/source/tests/test-workspace/test-ws2&quot; &amp;&amp; CARGO_BUILD_BUILD_DIR=&quot;/nix/var/nix/builds/nix-70602-3528800371/.tmpFY4D5e/build-tmp&quot; CARGO_TARGET_DIR=&quot;/nix/var/nix/builds/nix-70602-3528800371/.tmpFY4D5e&quot; &quot;/nix/var/nix/builds/nix-70602-3528800371/source/target/aarch64-apple-darwin/release/cargo-deb&quot; &quot;--no-dbgsym&quot; &quot;--fast&quot; &quot;--color=always&quot;
/nix/var/nix/builds/nix-70602-3528800371/.tmpFY4D5e

failures:
    no_dbgsym
    no_dbgsym_strip
    no_symbols_for_dbgsym

test result: FAILED(B. 2 passed; 3 failed; 0 ignored; 0 measured; 12 filtered out; finished in 1.04s

error: test failed, to rerun pass `--test command`</pre>

sslmate-agent
<pre>  File &quot;/nix/store/nxzj5vxcipy1pprq3nd8v8lnc2myp6lc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 603, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/nxzj5vxcipy1pprq3nd8v8lnc2myp6lc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

z-library-desktop
<pre>/nix/var/nix/builds/nix-70602-3528800373/root/opt/Z-Library/resources /nix/var/nix/builds/nix-70602-3528800373/root
/nix/var/nix/builds/nix-70602-3528800373/root
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-70602-3528800373/ in /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0
stripping (with command strip and flags -S) in  /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0/bin /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0/Applications
signing /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0
ERROR: noBrokenSymlinks: the symlink /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0/Applications/Z-Library.app/Contents/Resources/icon.icns points to a missing target: /nix/store/dhgivjp6xisdvdll3p5xnrkdrn8prv41-z-library-desktop-3.1.0/opt/Z-Library/resources/app/dist/icon.icns
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
