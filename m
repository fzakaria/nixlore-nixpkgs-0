From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Mon, 13 Jul 2026 14:02:56 +0000
Message-ID: <541414.c4958780379@nixpkgs.nixlore.dev>
In-Reply-To: <541414@nixpkgs.nixlore.dev>
References: <541414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541414#issuecomment-4958780379
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the test failures are fixed in #541462. There are two other problems:

- Some banners appear in `doctest/test.py` and `tests/cmdline.py`, such as
```
    Python 3.y.z | Packaged with love | (main, Tuesday, 01 January 1980) [Compiler]
    Type 'copyright', 'credits' or 'license' for more information
    IPython 9.y.z -- An enhanced Interactive Python. Type '?' for help.
    Tip: unset SOURCE_DATE_EPOCH to restore dynamic banner.
```
This seems to imply the fix for https://github.com/ipython/ipython/issues/15207 is not working, although nixos-unstable is on IPython 9.14.0.

- A warning pops up in `plot/plot3d/plot3d.py`. This is caused by the SciPy 1.18 upgrade, because [scipy.interpolate.BivariateSpline.ev now always returns an ndarray](https://docs.scipy.org/doc/scipy-1.18.0/reference/generated/scipy.interpolate.BivariateSpline.ev.html).
```
**********************************************************************
File "/nix/store/1v0fh2y7wsqjpafvhhl19zm8q7ncdcq0-sage-src-10.9/src/sage/plot/plot3d/plot3d.py", line 320, in sage.plot.plot3d.plot3d._Coordinates.to_cartesian
Failed example:
    spherical_plot3d(f,(0,2*pi),(0,pi))
Expected:
    Graphics3d Object
Got:
    doctest:warning
      File "<doctest sage.plot.plot3d.plot3d._Coordinates.to_cartesian[35]>", line 1, in <module>
        spherical_plot3d(f,(Integer(0),Integer(2)*pi),(Integer(0),pi))
      File "/nix/store/8g7w85frvlsh89n1m7vn5xws9hj5px8h-python3-3.14.6-env/lib/python3.14/site-packages/sage/repl/rich_output/display_manager.py", line 800, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/8g7w85frvlsh89n1m7vn5xws9hj5px8h-python3-3.14.6-env/lib/python3.14/site-packages/sage/repl/rich_output/display_manager.py", line 622, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/8g7w85frvlsh89n1m7vn5xws9hj5px8h-python3-3.14.6-env/lib/python3.14/site-packages/sage/repl/rich_output/display_manager.py", line 587, in _call_rich_repr
        warnings.warn(
      File "/nix/store/8g7w85frvlsh89n1m7vn5xws9hj5px8h-python3-3.14.6-env/lib/python3.14/_py_warnings.py", line 230, in _showwarnmsg
        sw(msg.message, msg.category, msg.filename, msg.lineno,
    :
    sage.repl.rich_output.display_manager.RichReprWarning: Exception in _rich_repr_ while displaying object: only 0-dimensional arrays can be converted to Python scalars
    Graphics3d Object
```
You can run `nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/plot/plot3d/plot3d.py" "src/sage/doctest/test.py" "src/sage/tests/cmdline.py" ];}'` to reproduce the remaining failures.
