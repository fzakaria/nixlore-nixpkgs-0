From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Thu, 26 Feb 2026 22:32:15 +0000
Message-ID: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to disable a bunch of Python packages for everything but Python 3.13,  because they started to fail build with missing dependencies. The dependencies were both listed in `nativeCheckInputs` and adding them to runtime doesn't help either. There likely be some problem with python building in nixpkgs, because they did build before and are still building with Python 3.13.

```
nix build './#python312Packages.devpi-web' --builders ''
path '/home/jan/devel/nixpkgs/pkgs/development/python-modules/devpi-web' does not contain a 'flake.nix', searching up
warning: Git tree '/home/jan/devel/nixpkgs' is dirty
error: Cannot build '/nix/store/1iqpw7gnpdg9abzf2jvblvhlj01h9b8p-python3.12-devpi-web-5.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0z07dzmhyc8aqhlbbmcbx19zymya2zdv-python3.12-devpi-web-5.0.1-dist
         /nix/store/p5cshixks0pf33p6y0nqns9m059s5mlr-python3.12-devpi-web-5.0.1
       Last 25 log lines:
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > /nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File '/build/source/web/CHANGELOG.short.rst' cannot be found
       >   for path in _filter_existing_files(_filepaths)
       > running egg_info
       > creating devpi_web.egg-info
       > writing devpi_web.egg-info/PKG-INFO
       > writing dependency_links to devpi_web.egg-info/dependency_links.txt
       > writing entry points to devpi_web.egg-info/entry_points.txt
       > writing requirements to devpi_web.egg-info/requires.txt
       > writing top-level names to devpi_web.egg-info/top_level.txt
       > writing manifest file 'devpi_web.egg-info/SOURCES.txt'
       > reading manifest file 'devpi_web.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > adding license file 'LICENSE'
       > writing manifest file 'devpi_web.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >         wheel
       >   setuptools_changelog_shortener
```

examples include:
 - ~~https://github.com/NixOS/nixpkgs/pull/494489/changes#diff-5fe8484d6139bd9048cdc83b2599a8d86414a43da9652830bff7b79e586139c5R47~~ https://github.com/NixOS/nixpkgs/pull/495035
 - https://github.com/NixOS/nixpkgs/pull/492911/changes#diff-4638fcfb1c4315c1c7f2de82c4a0fc60ae626c421f1a877b3554d6638e311b6bR25

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494500
