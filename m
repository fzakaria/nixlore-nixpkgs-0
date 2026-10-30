From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.imageio
Date: Fri, 30 Oct 2026 20:28:37 +0000
Message-ID: <581123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581123
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce
```
nix-shell -p python313Packages.imageio
nix-shell -p python312Packages.imageio
nix-shell -p python314Packages.imageio
```
All of the above fail to build with two failing tests:
```
> FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
> FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
```
I have tried to bump the version of imageio in nixpkgs to `master` and this didn't resolve the issue.
I have tried to build the source code of imageio using `python3 -m build` after using the default.nix for this package in nixpkgs to create a shell, and imageio does build on master, but it uses it's own pinned dependencies I guess.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351205333

### Relevant log output
```console
this derivation will be built:
  /nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv
building '/nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
unpacking source archive /nix/store/rnqffmsyjhv66yjaxlcnym7rrkkjp4b8-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_v2.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating ImageIO.egg-info
writing ImageIO.egg-info/PKG-INFO
writing dependency_links to ImageIO.egg-info/dependency_links.txt
writing entry points to ImageIO.egg-info/entry_points.txt
writing requirements to ImageIO.egg-info/requires.txt
writing top-level names to ImageIO.egg-info/top_level.txt
writing manifest file 'ImageIO.egg-info/SOURCES.txt'
reading manifest file 'ImageIO.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/_build'
no previously-included directories found matching 'docs/ext/__pycache__'
warning: no files found matching 'tests/*.md'
warning: no previously-included files matching '.git*' found anywhere in distribution
warning: no previously-included files matching '*.pyo' found anywhere in distribution
warning: no previously-included files matching '*.pyc' found anywhere in distribution
adding license file 'LICENSE'
writing manifest file 'ImageIO.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/imageio
copying imageio/v3.py -> build/lib/imageio
copying imageio/v2.py -> build/lib/imageio
copying imageio/__main__.py -> build/lib/imageio
copying imageio/typing.py -> build/lib/imageio
copying imageio/__init__.py -> build/lib/imageio
copying imageio/testing.py -> build/lib/imageio
copying imageio/freeze.py -> build/lib/imageio
creating build/lib/imageio/core
copying imageio/core/fetching.py -> build/lib/imageio/core
copying imageio/core/v3_plugin_api.py -> build/lib/imageio/core
copying imageio/core/util.py -> build/lib/imageio/core
copying imageio/core/__init__.py -> build/lib/imageio/core
copying imageio/core/legacy_plugin_wrapper.py -> build/lib/imageio/core
copying imageio/core/imopen.py -> build/lib/imageio/core
copying imageio/core/findlib.py -> build/lib/imageio/core
copying imageio/core/format.py -> build/lib/imageio/core
copying imageio/core/request.py -> build/lib/imageio/core
creating build/lib/imageio/plugins
copying imageio/plugins/tifffile_v3.py -> build/lib/imageio/plugins
copying imageio/plugins/swf.py -> build/lib/imageio/plugins
copying imageio/plugins/ffmpeg.py -> build/lib/imageio/plugins
copying imageio/plugins/bsdf.py -> build/lib/imageio/plugins
copying imageio/plugins/simpleitk.py -> build/lib/imageio/plugins
copying imageio/plugins/freeimage.py -> build/lib/imageio/plugins
copying imageio/plugins/gdal.py -> build/lib/imageio/plugins
copying imageio/plugins/_swf.py -> build/lib/imageio/plugins
copying imageio/plugins/tifffile.py -> build/lib/imageio/plugins
copying imageio/plugins/pyav.py -> build/lib/imageio/plugins
copying imageio/plugins/fits.py -> build/lib/imageio/plugins
copying imageio/plugins/rawpy.py -> build/lib/imageio/plugins
copying imageio/plugins/freeimagemulti.py -> build/lib/imageio/plugins
copying imageio/plugins/pillowmulti.py -> build/lib/imageio/plugins
copying imageio/plugins/lytro.py -> build/lib/imageio/plugins
copying imageio/plugins/_tifffile.py -> build/lib/imageio/plugins
copying imageio/plugins/pillow.py -> build/lib/imageio/plugins
copying imageio/plugins/__init__.py -> build/lib/imageio/plugins
copying imageio/plugins/npz.py -> build/lib/imageio/plugins
copying imageio/plugins/feisem.py -> build/lib/imageio/plugins
copying imageio/plugins/_freeimage.py -> build/lib/imageio/plugins
copying imageio/plugins/opencv.py -> build/lib/imageio/plugins
copying imageio/plugins/pillow_info.py -> build/lib/imageio/plugins
copying imageio/plugins/grab.py -> build/lib/imageio/plugins
copying imageio/plugins/_bsdf.py -> build/lib/imageio/plugins
copying imageio/plugins/example.py -> build/lib/imageio/plugins
copying imageio/plugins/spe.py -> build/lib/imageio/plugins
copying imageio/plugins/dicom.py -> build/lib/imageio/plugins
copying imageio/plugins/_dicom.py -> build/lib/imageio/plugins
copying imageio/plugins/pillow_legacy.py -> build/lib/imageio/plugins
creating build/lib/imageio/config
copying imageio/config/__init__.py -> build/lib/imageio/config
copying imageio/config/extensions.py -> build/lib/imageio/config
copying imageio/config/plugins.py -> build/lib/imageio/config
running egg_info
writing ImageIO.egg-info/PKG-INFO
writing dependency_links to ImageIO.egg-info/dependency_links.txt
writing entry points to ImageIO.egg-info/entry_points.txt
writing requirements to ImageIO.egg-info/requires.txt
writing top-level names to ImageIO.egg-info/top_level.txt
reading manifest file 'ImageIO.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/_build'
no previously-included directories found matching 'docs/ext/__pycache__'
warning: no files found matching 'tests/*.md'
warning: no previously-included files matching '.git*' found anywhere in distribution
warning: no previously-included files matching '*.pyo' found anywhere in distribution
warning: no previously-included files matching '*.pyc' found anywhere in distribution
adding license file 'LICENSE'
writing manifest file 'ImageIO.egg-info/SOURCES.txt'
copying imageio/py.typed -> build/lib/imageio
copying imageio/v2.pyi -> build/lib/imageio
copying imageio/v3.pyi -> build/lib/imageio
copying imageio/config/extensions.pyi -> build/lib/imageio/config
copying imageio/config/plugins.pyi -> build/lib/imageio/config
copying imageio/core/format.pyi -> build/lib/imageio/core
copying imageio/core/legacy_plugin_wrapper.pyi -> build/lib/imageio/core
copying imageio/core/request.pyi -> build/lib/imageio/core
copying imageio/core/imopen.pyi -> build/lib/imageio/core
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/imageio
copying build/lib/imageio/v3.py -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/v2.py -> build/bdist.linux-x86_64/wheel/./imageio
creating build/bdist.linux-x86_64/wheel/imageio/plugins
copying build/lib/imageio/plugins/tifffile_v3.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/swf.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/ffmpeg.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/bsdf.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/simpleitk.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/freeimage.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/gdal.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/_swf.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/tifffile.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/pyav.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/fits.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/rawpy.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/freeimagemulti.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/pillowmulti.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/lytro.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/_tifffile.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/pillow.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/__init__.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/npz.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/feisem.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/_freeimage.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/opencv.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/pillow_info.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/grab.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/_bsdf.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/example.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/spe.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/dicom.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/_dicom.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/plugins/pillow_legacy.py -> build/bdist.linux-x86_64/wheel/./imageio/plugins
copying build/lib/imageio/v2.pyi -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/__main__.py -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/typing.py -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/__init__.py -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/testing.py -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/py.typed -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/v3.pyi -> build/bdist.linux-x86_64/wheel/./imageio
copying build/lib/imageio/freeze.py -> build/bdist.linux-x86_64/wheel/./imageio
creating build/bdist.linux-x86_64/wheel/imageio/config
copying build/lib/imageio/config/__init__.py -> build/bdist.linux-x86_64/wheel/./imageio/config
copying build/lib/imageio/config/extensions.py -> build/bdist.linux-x86_64/wheel/./imageio/config
copying build/lib/imageio/config/plugins.py -> build/bdist.linux-x86_64/wheel/./imageio/config
copying build/lib/imageio/config/extensions.pyi -> build/bdist.linux-x86_64/wheel/./imageio/config
copying build/lib/imageio/config/plugins.pyi -> build/bdist.linux-x86_64/wheel/./imageio/config
creating build/bdist.linux-x86_64/wheel/imageio/core
copying build/lib/imageio/core/format.pyi -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/fetching.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/v3_plugin_api.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/legacy_plugin_wrapper.pyi -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/util.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/request.pyi -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/imopen.pyi -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/__init__.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/legacy_plugin_wrapper.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/imopen.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/findlib.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/format.py -> build/bdist.linux-x86_64/wheel/./imageio/core
copying build/lib/imageio/core/request.py -> build/bdist.linux-x86_64/wheel/./imageio/core
running install_egg_info
Copying ImageIO.egg-info to build/bdist.linux-x86_64/wheel/./ImageIO-2.37.2-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/imageio-2.37.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-rdnxzy57/imageio-2.37.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'imageio/__init__.py'
adding 'imageio/__main__.py'
adding 'imageio/freeze.py'
adding 'imageio/py.typed'
adding 'imageio/testing.py'
adding 'imageio/typing.py'
adding 'imageio/v2.py'
adding 'imageio/v2.pyi'
adding 'imageio/v3.py'
adding 'imageio/v3.pyi'
adding 'imageio/config/__init__.py'
adding 'imageio/config/extensions.py'
adding 'imageio/config/extensions.pyi'
adding 'imageio/config/plugins.py'
adding 'imageio/config/plugins.pyi'
adding 'imageio/core/__init__.py'
adding 'imageio/core/fetching.py'
adding 'imageio/core/findlib.py'
adding 'imageio/core/format.py'
adding 'imageio/core/format.pyi'
adding 'imageio/core/imopen.py'
adding 'imageio/core/imopen.pyi'
adding 'imageio/core/legacy_plugin_wrapper.py'
adding 'imageio/core/legacy_plugin_wrapper.pyi'
adding 'imageio/core/request.py'
adding 'imageio/core/request.pyi'
adding 'imageio/core/util.py'
adding 'imageio/core/v3_plugin_api.py'
adding 'imageio/plugins/__init__.py'
adding 'imageio/plugins/_bsdf.py'
adding 'imageio/plugins/_dicom.py'
adding 'imageio/plugins/_freeimage.py'
adding 'imageio/plugins/_swf.py'
adding 'imageio/plugins/_tifffile.py'
adding 'imageio/plugins/bsdf.py'
adding 'imageio/plugins/dicom.py'
adding 'imageio/plugins/example.py'
adding 'imageio/plugins/feisem.py'
adding 'imageio/plugins/ffmpeg.py'
adding 'imageio/plugins/fits.py'
adding 'imageio/plugins/freeimage.py'
adding 'imageio/plugins/freeimagemulti.py'
adding 'imageio/plugins/gdal.py'
adding 'imageio/plugins/grab.py'
adding 'imageio/plugins/lytro.py'
adding 'imageio/plugins/npz.py'
adding 'imageio/plugins/opencv.py'
adding 'imageio/plugins/pillow.py'
adding 'imageio/plugins/pillow_info.py'
adding 'imageio/plugins/pillow_legacy.py'
adding 'imageio/plugins/pillowmulti.py'
adding 'imageio/plugins/pyav.py'
adding 'imageio/plugins/rawpy.py'
adding 'imageio/plugins/simpleitk.py'
adding 'imageio/plugins/spe.py'
adding 'imageio/plugins/swf.py'
adding 'imageio/plugins/tifffile.py'
adding 'imageio/plugins/tifffile_v3.py'
adding 'imageio-2.37.2.dist-info/licenses/LICENSE'
adding 'imageio-2.37.2.dist-info/METADATA'
adding 'imageio-2.37.2.dist-info/WHEEL'
adding 'imageio-2.37.2.dist-info/entry_points.txt'
adding 'imageio-2.37.2.dist-info/top_level.txt'
adding 'imageio-2.37.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built imageio-2.37.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for imageio-2.37.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed imageio-2.37.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2
checking for references to /build/ in /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2...
patching script interpreter paths in /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2
stripping (with command strip and flags -S -p) in  /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2/lib /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5w16dpy5lgih395znlri3vsaj4c980dy-python3.13-imageio-2.37.2-dist
checking for references to /build/ in /nix/store/5w16dpy5lgih395znlri3vsaj4c980dy-python3.13-imageio-2.37.2-dist...
patching script interpreter paths in /nix/store/5w16dpy5lgih395znlri3vsaj4c980dy-python3.13-imageio-2.37.2-dist
Rewriting #!/nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17/bin/python3.13 to #!/nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17
wrapping `/nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2/bin/imageio_remove_bin'...
Rewriting #!/nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17/bin/python3.13 to #!/nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17
wrapping `/nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2/bin/imageio_download_bin'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest --ignore-glob=tests/test_freeimage.py -m not\ \(needs_internet\) --test-images=file:///nix/store/r4dx3hk34ihlxxb2miqla666wmidaf43-source
============================= test session starts ==============================
platform linux -- Python 3.13.17, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 307 items / 17 deselected / 3 skipped / 290 selected                 

tests/test_bsdf.py .......                                               [  2%]
tests/test_config.py .                                                   [  2%]
tests/test_core.py ..................................................... [ 21%]
                                                                         [ 21%]
tests/test_dicom.py ........                                             [ 23%]
tests/test_fei_tiff.py ..                                                [ 24%]
tests/test_ffmpeg.py .................x.xx....                           [ 33%]
tests/test_ffmpeg_info.py ..                                             [ 33%]
tests/test_fits.py ...                                                   [ 34%]
tests/test_format.py .............                                       [ 39%]
tests/test_grab.py ..                                                    [ 40%]
tests/test_legacy_plugin_wrapper.py ...                                  [ 41%]
tests/test_lytro.py ........                                             [ 43%]
tests/test_meta.py ...                                                   [ 44%]
tests/test_npz.py ..                                                     [ 45%]
tests/test_pillow.py ......F......................................       [ 61%]
tests/test_pillow_legacy.py .F..xx.......                                [ 65%]
tests/test_pyav.py ........................x....                         [ 75%]
tests/test_simpleitk.py s                                                [ 75%]
tests/test_spe.py ......                                                 [ 77%]
tests/test_swf.py ....                                                   [ 79%]
tests/test_tifffile.py ....................                              [ 86%]
tests/test_tifffile_v3.py ...............................                [ 96%]
tests/test_v2.py .........                                               [100%]

=================================== FAILURES ===================================
________________________________ test_png_16bit ________________________________

test_images = PosixPath('/build/source/.test_images')
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_png_16bit0')

    def test_png_16bit(test_images, tmp_path):
        im = np.load(test_images / "chelsea.npy")[..., 0]
>       iio.imwrite(
            tmp_path / "1.png",
            2 * im.astype(np.uint16),
            plugin="pillow",
            mode="I;16",
        )

tests/test_pillow.py:103: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
imageio/v3.py:147: in imwrite
    encoded = img_file.write(image, **kwargs)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
imageio/plugins/pillow.py:445: in write
    pil_frame = Image.fromarray(frame, mode=mode)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = array([[286, 286, 282, ...,  90,  90,  90],
       [292, 290, 286, ...,  92,  90,  94],
       [296, 294, 292, ...,  9...[256, 278, 268, ..., 332, 332, 334],
       [278, 254, 250, ..., 322, 322, 324]],
      shape=(300, 451), dtype=uint16)
mode = 'I;16'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
                typemode, rawmode, color_modes = _fromarray_typemap[typekey]
            except KeyError as e:
                typekey_shape, typestr = typekey
                msg = f"Cannot handle this data type: {typekey_shape}, {typestr}"
                raise TypeError(msg) from e
        if mode is not None:
            if mode != typemode and mode not in color_modes:
                msg = "Invalid mode for data type"
>               raise ValueError(msg)
E               ValueError: Invalid mode for data type

/nix/store/rl26wd4qavd0xqk461dz2gsza8r6aiyk-python3.13-pillow-13.0.0/lib/python3.13/site-packages/PIL/Image.py:3451: ValueError
___________________________________ test_png ___________________________________

test_images = PosixPath('/build/source/.test_images')
tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_png0')

    @deprecated_test
    def test_png(test_images, tmp_path):
        fnamebase = str(tmp_path / "test")
    
        for isfloat in (False, True):
            for crop in (0, 1, 2):
                for colors in (0, 1, 3, 4):
                    fname = fnamebase + "%i.%i.%i.png" % (isfloat, crop, colors)
                    rim = get_ref_im(colors, crop, isfloat)
                    imageio.imsave(fname, rim, format="PNG-PIL")
                    im = imageio.imread(fname, format="PNG-PIL")
                    mul = 255 if isfloat else 1
                    assert_close(rim * mul, im, 0.1)  # lossless
    
        # Parameters
        im = imageio.imread(test_images / "chelsea.png", ignoregamma=True, format="PNG-PIL")
        imageio.imsave(fnamebase + ".png", im, interlaced=True)
    
        # Parameter fail
        with pytest.raises(TypeError):
            imageio.imread(test_images / "chelsea.png", notavalidk=True, format="PNG-PIL")
    
        with pytest.raises(TypeError):
            imageio.imsave(fnamebase + ".png", im, notavalidk=True, format="PNG-PIL")
    
        # Compression
        imageio.imsave(fnamebase + "1.png", im, compression=0, format="PNG-PIL")
        imageio.imsave(fnamebase + "2.png", im, compression=9, format="PNG-PIL")
        s1 = os.stat(fnamebase + "1.png").st_size
        s2 = os.stat(fnamebase + "2.png").st_size
        assert s2 < s1
        # Fail
        with pytest.raises(ValueError):
            imageio.imsave(fnamebase + ".png", im, compression=12, format="PNG-PIL")
    
        # Quantize
        imageio.imsave(fnamebase + "1.png", im, quantize=256, format="PNG-PIL")
        imageio.imsave(fnamebase + "2.png", im, quantize=4, format="PNG-PIL")
    
        im = imageio.imread(
            fnamebase + "2.png", format="PNG-PIL"
        )  # touch palette read code
        s1 = os.stat(fnamebase + "1.png").st_size
        s2 = os.stat(fnamebase + "2.png").st_size
        assert s1 > s2
        # Fail
        fname = fnamebase + "1.png"
        with pytest.raises(ValueError):
            imageio.imsave(fname, im[:, :, :3], quantize=300, format="PNG-PIL")
    
        with pytest.raises(ValueError):
            imageio.imsave(fname, im[:, :, 0], quantize=100, format="PNG-PIL")
    
        # 16b bit images
        im = imageio.imread(test_images / "chelsea.png")[:, :, 0]
>       imageio.imsave(fnamebase + "1.png", im.astype("uint16") * 2, format="PNG-PIL")

tests/test_pillow_legacy.py:157: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
imageio/v2.py:397: in imwrite
    return file.write(im, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^
imageio/core/legacy_plugin_wrapper.py:253: in write
    writer.append_data(image, metadata)
imageio/core/format.py:590: in append_data
    return self._append_data(im, total_meta)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
imageio/plugins/pillow_legacy.py:454: in _append_data
    PillowFormat.Writer._append_data(self, im, meta)
imageio/plugins/pillow_legacy.py:372: in _append_data
    img = ndarray_to_pil(
imageio/plugins/pillow_legacy.py:819: in ndarray_to_pil
    return Image.fromarray(arr, mode)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = array([[286, 286, 282, ...,  90,  90,  90],
       [292, 290, 286, ...,  92,  90,  94],
       [296, 294, 292, ...,  9...[256, 278, 268, ..., 332, 332, 334],
       [278, 254, 250, ..., 322, 322, 324]],
      shape=(300, 451), dtype=uint16)
mode = 'I;16'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
                typemode, rawmode, color_modes = _fromarray_typemap[typekey]
            except KeyError as e:
                typekey_shape, typestr = typekey
                msg = f"Cannot handle this data type: {typekey_shape}, {typestr}"
                raise TypeError(msg) from e
        if mode is not None:
            if mode != typemode and mode not in color_modes:
                msg = "Invalid mode for data type"
>               raise ValueError(msg)
E               ValueError: Invalid mode for data type

/nix/store/rl26wd4qavd0xqk461dz2gsza8r6aiyk-python3.13-pillow-13.0.0/lib/python3.13/site-packages/PIL/Image.py:3451: ValueError
------------------------------ Captured log call -------------------------------
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
WARNING  imageio:util.py:42 Lossy conversion from float32 to uint8. Range [0, 1]. Convert image to uint8 prior to saving to suppress this warning.
=============================== warnings summary ===============================
tests/test_bsdf.py::test_singleton
  /build/source/tests/test_bsdf.py:77: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert np.all(im1 == im2)

tests/test_bsdf.py: 20 warnings
tests/test_dicom.py: 3 warnings
tests/test_ffmpeg.py: 11 warnings
tests/test_fits.py: 1 warning
tests/test_npz.py: 6 warnings
tests/test_swf.py: 32 warnings
tests/test_tifffile.py: 13 warnings
tests/test_v2.py: 1 warning
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/_methods.py:70: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    return umr_all(a, axis, dtype, out, keepdims)

tests/test_bsdf.py::test_singleton
  /build/source/tests/test_bsdf.py:81: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert len(ims) == 1 and np.all(im1 == ims[0])

tests/test_bsdf.py::test_series
  /build/source/tests/test_bsdf.py:110: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert np.all(im1 == im2)

tests/test_bsdf.py::test_series
tests/test_bsdf.py::test_series
tests/test_bsdf.py::test_series
  /build/source/tests/test_bsdf.py:114: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert len(ims2) == 3 and all(np.all(ims1[i] == ims2[i]) for i in range(3))

tests/test_bsdf.py::test_series
tests/test_bsdf.py::test_series
tests/test_bsdf.py::test_series
  /build/source/tests/test_bsdf.py:119: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert len(ims3) == 3 and all(np.all(ims1[i] == ims3[i]) for i in range(3))

tests/test_bsdf.py::test_series_unclosed
tests/test_bsdf.py::test_series_unclosed
tests/test_bsdf.py::test_series_unclosed
  /build/source/tests/test_bsdf.py:143: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert len(ims2) == 3 and all(np.all(ims1[i] == ims2[i]) for i in range(3))

tests/test_bsdf.py::test_series_unclosed
  /build/source/tests/test_bsdf.py:149: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert np.all(ims1[2] == r.get_data(2))

tests/test_bsdf.py::test_random_access
tests/test_bsdf.py::test_random_access
tests/test_bsdf.py::test_random_access
tests/test_bsdf.py::test_random_access
tests/test_bsdf.py::test_random_access
tests/test_bsdf.py::test_random_access
  /build/source/tests/test_bsdf.py:163: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert np.all(ims1[i] == r.get_data(i))

tests/test_bsdf.py::test_volume
  /build/source/tests/test_bsdf.py:179: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert np.all(vol1 == vol2)

tests/test_core.py::test_util_image
  /build/source/tests/test_core.py:388: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    im2 = im + 1

tests/test_core.py: 2 warnings
tests/test_ffmpeg.py: 11 warnings
tests/test_swf.py: 10 warnings
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/_methods.py:49: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    return umr_sum(a, axis, dtype, out, keepdims, initial, where)

tests/test_core.py::test_imopen_extension_malformatted[.jpg]
  /build/source/imageio/core/request.py:269: DeprecationWarning: The usage of `format_hint` is deprecated and will be removed in ImageIO v3. Use `extension` instead.
    warnings.warn(

tests/test_dicom.py::test_different_read_modes
tests/test_dicom.py::test_different_read_modes
  /build/source/tests/test_dicom.py:135: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (vol == vol2).all()

tests/test_dicom.py: 8 warnings
tests/test_tifffile.py: 13 warnings
tests/test_v2.py: 8 warnings
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/numeric.py:2507: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    result = (less_equal(abs(x - y), atol + rtol * abs(y))

tests/test_dicom.py::test_v3_reading
tests/test_tifffile.py::test_stk_volume
tests/test_v2.py::test_reader
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/numeric.py:2508: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    & isfinite(y)

tests/test_dicom.py::test_v3_reading
tests/test_tifffile.py::test_stk_volume
tests/test_tifffile.py::test_bool_writing
tests/test_v2.py::test_reader
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/numeric.py:2509: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    | (x == y))

tests/test_fei_tiff.py: 2 warnings
tests/test_ffmpeg.py: 20 warnings
  /nix/store/l22wby003c2kxrf36s8h2bisif9nbcpb-python3.13-numpy-2.4.4/lib/python3.13/site-packages/numpy/_core/_methods.py:132: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    ret = umr_sum(arr, axis, dtype, out, keepdims, where=where)

tests/test_ffmpeg.py::test_read_and_write
tests/test_ffmpeg.py::test_read_and_write
  /build/source/tests/test_ffmpeg.py:158: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im11 == im21).all() and (im11 == im31).all()

tests/test_ffmpeg.py::test_read_and_write
tests/test_ffmpeg.py::test_read_and_write
  /build/source/tests/test_ffmpeg.py:159: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im12 == im22).all() and (im12 == im32).all()

tests/test_ffmpeg.py::test_read_and_write
tests/test_ffmpeg.py::test_read_and_write
  /build/source/tests/test_ffmpeg.py:160: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im13 == im23).all() and (im13 == im33).all()

tests/test_ffmpeg.py::test_read_and_write
  /build/source/tests/test_ffmpeg.py:162: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert not (im11 == im12).all()

tests/test_ffmpeg.py::test_read_and_write
  /build/source/tests/test_ffmpeg.py:163: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert not (im11 == im13).all()

tests/test_ffmpeg.py: 20 warnings
  /build/source/tests/test_ffmpeg.py:178: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    diff = np.abs(im1.astype(np.float32) - im2.astype(np.float32))

tests/test_ffmpeg.py: 20 warnings
  /build/source/tests/test_ffmpeg.py:222: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    diff = np.abs(im1[:, ::2].astype(np.float32) - im2.astype(np.float32))

tests/test_ffmpeg.py::test_reader_more
  /build/source/tests/test_ffmpeg.py:331: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im2).all()

tests/test_ffmpeg.py::test_reader_more
  /build/source/tests/test_ffmpeg.py:332: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im3).all()

tests/test_ffmpeg.py::test_reader_more
  /build/source/tests/test_ffmpeg.py:333: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert not (im1 == im4).all()

tests/test_fits.py::test_fits_reading
  /build/source/tests/test_fits.py:59: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == ims[0]).all()

tests/test_legacy_plugin_wrapper.py: 7 warnings
tests/test_pillow.py: 3 warnings
tests/test_pillow_legacy.py: 1 warning
  /build/source/imageio/plugins/pillow_legacy.py:646: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    im.getdata()[0]

tests/test_legacy_plugin_wrapper.py: 4 warnings
tests/test_pillow.py: 2 warnings
tests/test_pillow_legacy.py: 36 warnings
  /build/source/imageio/plugins/pillow_legacy.py:339: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    self._im.getdata()[0]

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:42: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == im2).all()

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:49: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == im2).all()

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:56: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == im3).all()

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:71: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (ims[0] == im2).all()

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:72: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (ims[1] == im3).all()

tests/test_npz.py::test_npz_reading_writing
  /build/source/tests/test_npz.py:73: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (ims[2] == im4).all()

tests/test_pyav.py::test_lagging_video_stream
  /nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=383) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_spe.py::test_metadata
  /build/source/imageio/plugins/spe.py:916: UserWarning: Failed to decode "sw_version" metadata string. Check `char_encoding` parameter.
    warnings.warn(

tests/test_spe.py::test_metadata
  /build/source/imageio/plugins/spe.py:344: UserWarning: Failed to decode SDT-control metadata field `sequence_type`: 'INVA'
    warnings.warn(

tests/test_spe.py::test_metadata
  /build/source/imageio/plugins/spe.py:425: UserWarning: Failed to decode SDT-control laser modulation script. Bad char_encoding?
    warnings.warn(

tests/test_swf.py::test_reading_saving
  /build/source/tests/test_swf.py:47: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (R.get_data(3) == ims1[3]).all()

tests/test_swf.py::test_reading_saving
  /build/source/tests/test_swf.py:58: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (R.get_data(10) == ims1[0]).all()

tests/test_swf.py: 10 warnings
  /build/source/tests/test_swf.py:81: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im2).all()

tests/test_swf.py: 10 warnings
  /build/source/tests/test_swf.py:88: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im3).all()

tests/test_swf.py: 10 warnings
  /build/source/tests/test_swf.py:96: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im4).all()

tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:65: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == im2).all()

tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:73: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im == im2).all()  # note: this does not imply that the shape match!

tests/test_tifffile.py::test_tifffile_reading_writing
tests/test_tifffile.py::test_tifffile_reading_writing
tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:77: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (ims[i] == im2).all()

tests/test_tifffile.py::test_tifffile_reading_writing
tests/test_tifffile.py::test_tifffile_reading_writing
tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:86: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (vol[i] == im2).all()

tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:105: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (ims[0] == im2).all()

tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:122: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im3).all()

tests/test_tifffile.py::test_tifffile_reading_writing
  /build/source/tests/test_tifffile.py:131: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
    assert (im1 == im3).all()

tests/test_tifffile_v3.py::test_planarconfig
  /build/source/imageio/plugins/tifffile_v3.py:224: DeprecationWarning: <tifffile.TiffWriter.write> data with shape (3, 10, 10) and dtype 'uint8' are stored as RGB with separate component planes. Future versions will store such data as MINISBLACK in separate pages by default, unless the 'photometric' and 'planarconfig' parameters are specified.
    self._fh.write(image, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
= 2 failed, 281 passed, 4 skipped, 17 deselected, 6 xfailed, 351 warnings in 54.47s =
error: Cannot build '/nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5w16dpy5lgih395znlri3vsaj4c980dy-python3.13-imageio-2.37.2-dist
         /nix/store/risf9ifi1fa23z9mn3zvf7qflx6wisk5-python3.13-imageio-2.37.2
       Last 25 log lines:
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:86: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (vol[i] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:105: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (ims[0] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:122: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /build/source/tests/test_tifffile.py:131: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile_v3.py::test_planarconfig
       >   /build/source/imageio/plugins/tifffile_v3.py:224: DeprecationWarning: <tifffile.TiffWriter.write> data with shape (3, 10, 10) and dtype 'uint8' are stored as RGB with separate component planes. Future versions will store such data as MINISBLACK in separate pages by default, unless the 'photometric' and 'planarconfig' parameters are specified.
       >     self._fh.write(image, **kwargs)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
       > FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
       > = 2 failed, 281 passed, 4 skipped, 17 deselected, 6 xfailed, 351 warnings in 54.47s =
       For full logs, run:
         nix log /nix/store/8hvnxqwsyqkhzkxwviphj9l2zyw4dr07-python3.13-imageio-2.37.2.drv
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.12707.718f670e8453`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(phil): `""`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dkx8s3mwwnrxqvszx50cyh9fp0z31jl9-nixos-26.05/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581123
