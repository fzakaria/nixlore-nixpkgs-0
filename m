From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: add darwin support
Date: Sun, 08 Mar 2026 10:10:27 +0000
Message-ID: <497855.c4018777627@nixpkgs.nixlore.dev>
In-Reply-To: <497855@nixpkgs.nixlore.dev>
References: <497855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497855#issuecomment-4018777627
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error is for darwin:
```
@nix { "action": "setPhase", "phase": "fixupPhase" }
stripping java archives in /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086
checking for references to /nix/var/nix/builds/nix-75725-4270933458/ in /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086...
patching script interpreter paths in /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086
Normalized /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086/jmods/jogl.all.jmod
Normalized /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086/jmods/jcef.jmod
Normalized /nix/store/d3bfmqx1467p72sc6azjb1lin039mm1k-jcef-jetbrains-1086/jmods/gluegen.rt.jmod
Traceback (most recent call last):
  File "/nix/store/nxzj5vxcipy1pprq3nd8v8lnc2myp6lc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 603, in <module>
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/nxzj5vxcipy1pprq3nd8v8lnc2myp6lc-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File "/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8vpn383nlxg14a8y27pgdgmrjhs4sqgf-python3-3.13.12-env/lib/python3.13/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match
```
CC @theCapypara do you know perhaps this issue?
