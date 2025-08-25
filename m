From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Fix Python deps, the third time
Date: Mon, 25 Aug 2025 05:12:25 +0000
Message-ID: <436516.c3218855971@nixpkgs.nixlore.dev>
In-Reply-To: <436516@nixpkgs.nixlore.dev>
References: <436516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436516#issuecomment-3218855971
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know why this fixes the build. The Python wrapper doesn't have the hooks, for good reason, to take up dependencies into `PYTHONPATH`. Guess what's a Python dependency? `meson`!

QEMU build can't find meson, so it uses the vendored one, 1.5.0, which doesn't have our patches and messes up our `DT_RUNPATH`

Compare:

`withPackages`
```nix
mkShell {
  nativeBuildInputs = [
    (python3Packages.python.withPackages (ps: with ps; [ distlib ]))
    meson
  ];
}
```
```console
$ python3
Python 3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import mesonbuild
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import mesonbuild
ModuleNotFoundError: No module named 'mesonbuild'
>>> import distlib
>>> dir(distlib)
['DistlibException', 'NullHandler', '__builtins__', '__cached__', '__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__', '__version__', 'logger', 'logging']
```
Hook:
```
mkShell {
  nativeBuildInputs = [
    python3Packages.python
    python3Packages.distlib
    meson
  ];
}
```
```console
$ python3
Python 3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import mesonbuild
>>> dir(mesonbuild)
['__builtins__', '__cached__', '__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__']
>>> import distlib
>>> dir(distlib)
['DistlibException', 'NullHandler', '__builtins__', '__cached__', '__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__', '__version__', 'logger', 'logging']
```
So why doesn't it break the full `qemu` build, only `qemu-user`? That's because the full `qemu` build has `enableDocs`, so it got the hook from additional `python3Packages.*` dependencies:
```nix
mkShell {
  nativeBuildInputs = [
    (python3Packages.python.withPackages (ps: with ps; [ distlib ]))
    python3Packages.sphinx
    meson
  ];
}
```
```console
$ python3
Python 3.13.5 (main, Jun 11 2025, 15:36:57) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import mesonbuild
>>> dir(mesonbuild)
['__builtins__', '__cached__', '__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__']
>>>
