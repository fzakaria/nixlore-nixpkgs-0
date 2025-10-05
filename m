From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Sun, 05 Oct 2025 01:23:14 +0000
Message-ID: <442676.c3368655331@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3368655331
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried looking for some workaround to get builds going at least temporarily. Here are my findings so far:

---

You can get a bit further along by running the following first:
```
nix-shell -p esphome platformio platformio-core
esphome run $yourproject.yaml
rm -rf ~/.platformio
pio pkg install -d .esphome/build/$yourproject/
```
`platformio-core` seems to be necessary to at least successfully install `idf_tools.py`. This fails when running plain esphome.

Despite that `pio run -d .esphome/build/$yourproject` will still fail with the `kconfiglib` issue. This seems to be in part at least a `kconfiglib` (version?) compatibility problem. `kconfgen` comes alongside with the `espidf` package (i.e. is taken from `~/.platformio/penv/.espidf-5.4.2/lib/python3.13/site-packages/kconfgen/`) whereas the `kconfiglib` comes from the nix store and although you can import `kconfiglib` itself, `kconfiglib.core` is not importable in the plain package.
```
>>> import kconfiglib
>>> import kconfiglib.core
Traceback (most recent call last):
  File "<python-input-1>", line 1, in <module>
    import kconfiglib.core
ModuleNotFoundError: No module named 'kconfiglib.core'; 'kconfiglib' is not a package
```
At least in this aspect this seems more an `esphome` issue, as it is precisely `esphome` that pulls in this dep, not `platformio`.

---

Unfortunately it does not look like `kconfiglib 14.1.0` is supported even with `esp-idf 5.5.1` released recently. That said, upstream seems to have taken note of this and if you set up your project to use the latest `esp-idf`:
```
esp32:
  framework:
    type: esp-idf
    version: latest
    platform_version: 3.3.1
```
platformio will then attempt to manually reinstall correct version(s) of the python package(s), unconditionally:
```
"/nix/store/b58avxjlwyv35kgswgz2gb5hn0v0rsn5-python3-3.13.7-env/bin/python3.13" -m pip install -U --force-reinstall "cryptography>=2.1.4" "future>=0.15.2" "pyparsing>=2.0.3,<2.4.0" "kconfiglib==13.7.1"
Collecting cryptography>=2.1.4
  Downloading cryptography-46.0.2-cp311-abi3-manylinux_2_34_x86_64.whl.metadata (5.7 kB)
Collecting future>=0.15.2
  Using cached future-1.0.0-py3-none-any.whl.metadata (4.0 kB)
Collecting pyparsing<2.4.0,>=2.0.3
  Using cached pyparsing-2.3.1-py2.py3-none-any.whl.metadata (1.0 kB)
Collecting kconfiglib==13.7.1
  Using cached kconfiglib-13.7.1-py2.py3-none-any.whl.metadata (39 kB)
Collecting cffi>=2.0.0 (from cryptography>=2.1.4)
  Using cached cffi-2.0.0-cp313-cp313-manylinux2014_x86_64.manylinux_2_17_x86_64.whl.metadata (2.6 kB)
Collecting pycparser (from cffi>=2.0.0->cryptography>=2.1.4)
  Using cached pycparser-2.23-py3-none-any.whl.metadata (993 bytes)
Using cached kconfiglib-13.7.1-py2.py3-none-any.whl (145 kB)
Downloading cryptography-46.0.2-cp311-abi3-manylinux_2_34_x86_64.whl (4.5 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 4.5/4.5 MB 36.6 MB/s eta 0:00:00
Using cached future-1.0.0-py3-none-any.whl (491 kB)
Using cached pyparsing-2.3.1-py2.py3-none-any.whl (61 kB)
Using cached cffi-2.0.0-cp313-cp313-manylinux2014_x86_64.manylinux_2_17_x86_64.whl (219 kB)
Using cached pycparser-2.23-py3-none-any.whl (118 kB)
Installing collected packages: pyparsing, pycparser, kconfiglib, future, cffi, cryptography
ERROR: Could not install packages due to an OSError: [Errno 30] Read-only file system: '/nix/store/b58avxjlwyv35kgswgz2gb5hn0v0rsn5-python3-3.13.7-env/lib/python3.13/site-packages/pyparsing.py'

*** Error 1
```
---

This unfortunately seems to be impossible to fix with virtual environments either, because this patched `/nix/store/b58avxjlwyv35kgswgz2gb5hn0v0rsn5-python3-3.13.7-env/bin/python3.13` overrides the python prefix to `/nix/store/b58avxjlwyv35kgswgz2gb5hn0v0rsn5-python3-3.13.7-env`.

---

The most straightforward fix here would be to downgrade `kconfiglib` and call it a day. A correct solution, however would be to probably not have esphome+platformio pull python libraries used for *project builds* from nixpkgs, because versions of those python packages can differ depending on how the project is configured! PlatformIO+esp-idf seems to be quite comfortable with managing its own python prefix in `.platformio/penv/.espidf-$VERSION/...`
