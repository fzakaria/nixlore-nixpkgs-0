From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-mpv-shim: fix build on darwin
Date: Sat, 15 Nov 2025 01:22:36 +0000
Message-ID: <439766.c3535277118@nixpkgs.nixlore.dev>
In-Reply-To: <439766@nixpkgs.nixlore.dev>
References: <439766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439766#issuecomment-3535277118
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pyobjc-framework-WebKit still fails on both aarch64-darwin and x86_64-darwin:
```
python3.13-pyobjc-framework-WebKit> Traceback (most recent call last):
python3.13-pyobjc-framework-WebKit>   File "/nix/store/680i8whss31ngji1qb7khi2yy9angl50-python3.13-pyobjc-core-11.1/lib/python3.13/site-packages/objc/_lazyimport.py", line 77, in _loadBundle
python3.13-pyobjc-framework-WebKit>     bundle = loadBundle(
python3.13-pyobjc-framework-WebKit>         frameworkName,
python3.13-pyobjc-framework-WebKit>     ...<2 lines>...
python3.13-pyobjc-framework-WebKit>         scan_classes=False,
python3.13-pyobjc-framework-WebKit>     )
python3.13-pyobjc-framework-WebKit> ImportError: Bundle could not be loaded
python3.13-pyobjc-framework-WebKit> 
python3.13-pyobjc-framework-WebKit> During handling of the above exception, another exception occurred:
python3.13-pyobjc-framework-WebKit> 
python3.13-pyobjc-framework-WebKit> Traceback (most recent call last):
python3.13-pyobjc-framework-WebKit>   File "<string>", line 1, in <module>
python3.13-pyobjc-framework-WebKit>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.13-pyobjc-framework-WebKit>
python3.13-pyobjc-framework-WebKit>   File "<string>", line 1, in <lambda>
python3.13-pyobjc-framework-WebKit>     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
python3.13-pyobjc-framework-WebKit>                                                        ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
python3.13-pyobjc-framework-WebKit>   File "/nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/lib/python3.13/importlib/__init__.py", line 88, in import_module
python3.13-pyobjc-framework-WebKit>     return _bootstrap._gcd_import(name[level:], package, level)
python3.13-pyobjc-framework-WebKit>            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap_external>", line 1027, in exec_module
python3.13-pyobjc-framework-WebKit>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
python3.13-pyobjc-framework-WebKit>   File "/nix/store/jcpa86bm32d73h1lrc2zywcpa3cssn11-python3.13-pyobjc-framework-WebKit-11.1/lib/python3.13/site-packages/WebKit/__init__.py", line 73, in <module>
python3.13-pyobjc-framework-WebKit>     globals().pop("_setup")()
python3.13-pyobjc-framework-WebKit>     ~~~~~~~~~~~~~~~~~~~~~~~^^
python3.13-pyobjc-framework-WebKit>   File "/nix/store/jcpa86bm32d73h1lrc2zywcpa3cssn11-python3.13-pyobjc-framework-WebKit-11.1/lib/python3.13/site-packages/WebKit/__init__.py", line 16, in _setup
python3.13-pyobjc-framework-WebKit>     dir_func, getattr_func = objc.createFrameworkDirAndGetattr(
python3.13-pyobjc-framework-WebKit>                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
python3.13-pyobjc-framework-WebKit>         name="WebKit",
python3.13-pyobjc-framework-WebKit>         ^^^^^^^^^^^^^^
python3.13-pyobjc-framework-WebKit>     ...<10 lines>...
python3.13-pyobjc-framework-WebKit>         metadict=_metadata.__dict__,
python3.13-pyobjc-framework-WebKit>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-pyobjc-framework-WebKit>     )
python3.13-pyobjc-framework-WebKit>     ^
python3.13-pyobjc-framework-WebKit>   File "/nix/store/680i8whss31ngji1qb7khi2yy9angl50-python3.13-pyobjc-core-11.1/lib/python3.13/site-packages/objc/_lazyimport.py", line 130, in createFrameworkDirAndGetattr
python3.13-pyobjc-framework-WebKit>     bundle = globals_dict["__bundle__"] = _loadBundle(
python3.13-pyobjc-framework-WebKit>                                           ~~~~~~~~~~~^
python3.13-pyobjc-framework-WebKit>         name, frameworkIdentifier, frameworkPath
python3.13-pyobjc-framework-WebKit>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.13-pyobjc-framework-WebKit>     )
python3.13-pyobjc-framework-WebKit>     ^
python3.13-pyobjc-framework-WebKit>   File "/nix/store/680i8whss31ngji1qb7khi2yy9angl50-python3.13-pyobjc-core-11.1/lib/python3.13/site-packages/objc/_lazyimport.py", line 85, in _loadBundle
python3.13-pyobjc-framework-WebKit>     bundle = loadBundle(
python3.13-pyobjc-framework-WebKit>         frameworkName, {}, bundle_path=frameworkPath, scan_classes=False
python3.13-pyobjc-framework-WebKit>     )
python3.13-pyobjc-framework-WebKit> ImportError: Bundle could not be loaded
```
