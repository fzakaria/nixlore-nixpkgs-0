From: "kagurazaka-ayano" <kagurazaka-ayano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.control
Date: Mon, 20 Jul 2026 06:20:14 +0000
Message-ID: <543718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543718
X-GitHub-Login: kagurazaka-ayano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Include it in home.packages like this:
```nix
{pkgs, ...}: let
in {
  home.packages = with pkgs; [
    (pkgs.python314.withPackages
      (ps: with ps; [control matplotlib sympy numpy pandas]))
  ];
}
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336816382

### Relevant log output
```console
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
Running phase: unpackPhase
unpacking source archive /nix/store/9is40zrmvkcn3ngmvif4myw34q22zqv5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pyproject.toml"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.10.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating control.egg-info
writing control.egg-info/PKG-INFO
writing dependency_links to control.egg-info/dependency_links.txt
writing requirements to control.egg-info/requires.txt
writing top-level names to control.egg-info/top_level.txt
writing manifest file 'control.egg-info/SOURCES.txt'
/nix/store/25h125fvgqlbgqrm4zdwwa4iq6j5imhp-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for bac>
  return get_active_overrides().subprocess_timeout
reading manifest file 'control.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'Pending'
adding license file 'LICENSE'
writing manifest file 'control.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/control
copying control/dtime.py -> build/lib/control
copying control/bdalg.py -> build/lib/control
copying control/statesp.py -> build/lib/control
copying control/timeresp.py -> build/lib/control
copying control/ctrlplot.py -> build/lib/control
copying control/margins.py -> build/lib/control
copying control/sysnorm.py -> build/lib/control
copying control/__init__.py -> build/lib/control
copying control/xferfcn.py -> build/lib/control
copying control/frdata.py -> build/lib/control
copying control/exception.py -> build/lib/control
copying control/sisotool.py -> build/lib/control
copying control/_version.py -> build/lib/control
copying control/optimal.py -> build/lib/control
copying control/rlocus.py -> build/lib/control
copying control/statefbk.py -> build/lib/control
copying control/grid.py -> build/lib/control
copying control/mateqn.py -> build/lib/control
copying control/nichols.py -> build/lib/control
copying control/stochsys.py -> build/lib/control
copying control/config.py -> build/lib/control
copying control/timeplot.py -> build/lib/control
copying control/phaseplot.py -> build/lib/control
copying control/pzmap.py -> build/lib/control
copying control/lti.py -> build/lib/control
copying control/modelsimp.py -> build/lib/control
copying control/freqplot.py -> build/lib/control
copying control/iosys.py -> build/lib/control
copying control/canonical.py -> build/lib/control
copying control/passivity.py -> build/lib/control
copying control/delay.py -> build/lib/control
copying control/robust.py -> build/lib/control
copying control/descfcn.py -> build/lib/control
copying control/nlsys.py -> build/lib/control
copying control/ctrlutil.py -> build/lib/control
running egg_info
writing control.egg-info/PKG-INFO
writing dependency_links to control.egg-info/dependency_links.txt
writing requirements to control.egg-info/requires.txt
writing top-level names to control.egg-info/top_level.txt
/nix/store/25h125fvgqlbgqrm4zdwwa4iq6j5imhp-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for bac>
  return get_active_overrides().subprocess_timeout
reading manifest file 'control.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'Pending'
adding license file 'LICENSE'
writing manifest file 'control.egg-info/SOURCES.txt'
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'control.bench' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'control.bench' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'control.bench' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'control.bench' to be distributed and are
        already explicitly excluding 'control.bench' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'control.flatsys' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'control.flatsys' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'control.flatsys' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'control.flatsys' to be distributed and are
        already explicitly excluding 'control.flatsys' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'control.matlab' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'control.matlab' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'control.matlab' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'control.matlab' to be distributed and are
        already explicitly excluding 'control.matlab' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'control.tests' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'control.tests' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'control.tests' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'control.tests' to be distributed and are
        already explicitly excluding 'control.tests' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
creating build/lib/control/bench
copying control/bench/time_freqresp.py -> build/lib/control/bench
creating build/lib/control/flatsys
copying control/flatsys/__init__.py -> build/lib/control/flatsys
copying control/flatsys/basis.py -> build/lib/control/flatsys
copying control/flatsys/bezier.py -> build/lib/control/flatsys
copying control/flatsys/bspline.py -> build/lib/control/flatsys
copying control/flatsys/flatsys.py -> build/lib/control/flatsys
copying control/flatsys/linflat.py -> build/lib/control/flatsys
copying control/flatsys/poly.py -> build/lib/control/flatsys
copying control/flatsys/systraj.py -> build/lib/control/flatsys
creating build/lib/control/matlab
copying control/matlab/__init__.py -> build/lib/control/matlab
copying control/matlab/timeresp.py -> build/lib/control/matlab
copying control/matlab/wrappers.py -> build/lib/control/matlab
creating build/lib/control/tests
copying control/tests/__init__.py -> build/lib/control/tests
copying control/tests/bdalg_test.py -> build/lib/control/tests
copying control/tests/bspline_test.py -> build/lib/control/tests
copying control/tests/canonical_test.py -> build/lib/control/tests
copying control/tests/config_test.py -> build/lib/control/tests
copying control/tests/conftest.py -> build/lib/control/tests
copying control/tests/convert_test.py -> build/lib/control/tests
copying control/tests/ctrlplot_test.py -> build/lib/control/tests
copying control/tests/ctrlutil_test.py -> build/lib/control/tests
copying control/tests/delay_test.py -> build/lib/control/tests
copying control/tests/descfcn_test.py -> build/lib/control/tests
copying control/tests/discrete_test.py -> build/lib/control/tests
copying control/tests/docstrings_test.py -> build/lib/control/tests
copying control/tests/flatsys_test.py -> build/lib/control/tests
copying control/tests/frd_test.py -> build/lib/control/tests
copying control/tests/freqplot_test.py -> build/lib/control/tests
copying control/tests/freqresp_test.py -> build/lib/control/tests
copying control/tests/input_element_int_test.py -> build/lib/control/tests
copying control/tests/interconnect_test.py -> build/lib/control/tests
copying control/tests/iosys_test.py -> build/lib/control/tests
copying control/tests/kwargs_test.py -> build/lib/control/tests
copying control/tests/lti_test.py -> build/lib/control/tests
copying control/tests/margin_test.py -> build/lib/control/tests
copying control/tests/mateqn_test.py -> build/lib/control/tests
copying control/tests/matlab2_test.py -> build/lib/control/tests
copying control/tests/matlab_test.py -> build/lib/control/tests
copying control/tests/minreal_test.py -> build/lib/control/tests
copying control/tests/modelsimp_test.py -> build/lib/control/tests
copying control/tests/namedio_test.py -> build/lib/control/tests
copying control/tests/nichols_test.py -> build/lib/control/tests
copying control/tests/nlsys_test.py -> build/lib/control/tests
copying control/tests/nyquist_test.py -> build/lib/control/tests
copying control/tests/optimal_test.py -> build/lib/control/tests
copying control/tests/passivity_test.py -> build/lib/control/tests
copying control/tests/phaseplot_test.py -> build/lib/control/tests
copying control/tests/pzmap_test.py -> build/lib/control/tests
copying control/tests/response_test.py -> build/lib/control/tests
copying control/tests/rlocus_test.py -> build/lib/control/tests
copying control/tests/robust_test.py -> build/lib/control/tests
copying control/tests/sisotool_test.py -> build/lib/control/tests
copying control/tests/slycot_convert_test.py -> build/lib/control/tests
copying control/tests/statefbk_test.py -> build/lib/control/tests
copying control/tests/statesp_test.py -> build/lib/control/tests
copying control/tests/stochsys_test.py -> build/lib/control/tests
copying control/tests/sysnorm_test.py -> build/lib/control/tests
copying control/tests/timebase_test.py -> build/lib/control/tests
copying control/tests/timeplot_test.py -> build/lib/control/tests
copying control/tests/timeresp_test.py -> build/lib/control/tests
copying control/tests/trdata_test.py -> build/lib/control/tests
copying control/tests/type_conversion_test.py -> build/lib/control/tests
copying control/tests/xferfcn_input_test.py -> build/lib/control/tests
copying control/tests/xferfcn_test.py -> build/lib/control/tests
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/control
creating build/bdist.linux-x86_64/wheel/control/bench
copying build/lib/control/bench/time_freqresp.py -> build/bdist.linux-x86_64/wheel/./control/bench
copying build/lib/control/dtime.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/bdalg.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/statesp.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/timeresp.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/ctrlplot.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/margins.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/sysnorm.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/__init__.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/xferfcn.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/frdata.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/exception.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/sisotool.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/_version.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/optimal.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/rlocus.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/statefbk.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/grid.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/mateqn.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/nichols.py -> build/bdist.linux-x86_64/wheel/./control
creating build/bdist.linux-x86_64/wheel/control/matlab
copying build/lib/control/matlab/timeresp.py -> build/bdist.linux-x86_64/wheel/./control/matlab
copying build/lib/control/matlab/__init__.py -> build/bdist.linux-x86_64/wheel/./control/matlab
copying build/lib/control/matlab/wrappers.py -> build/bdist.linux-x86_64/wheel/./control/matlab
copying build/lib/control/stochsys.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/config.py -> build/bdist.linux-x86_64/wheel/./control
creating build/bdist.linux-x86_64/wheel/control/tests
copying build/lib/control/tests/iosys_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/bspline_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/freqresp_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/docstrings_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/statefbk_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/namedio_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/canonical_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/nichols_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/margin_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/flatsys_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/phaseplot_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/response_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/__init__.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/xferfcn_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/lti_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/optimal_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/input_element_int_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/modelsimp_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/interconnect_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/descfcn_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/ctrlutil_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/delay_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/timeresp_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/frd_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/sisotool_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/pzmap_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/stochsys_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/slycot_convert_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/minreal_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/config_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/sysnorm_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/discrete_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/trdata_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/mateqn_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/timeplot_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/xferfcn_input_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/ctrlplot_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/nlsys_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/freqplot_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/matlab_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/matlab2_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/timebase_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/robust_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/nyquist_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/rlocus_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/statesp_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/bdalg_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/type_conversion_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/kwargs_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/conftest.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/passivity_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/tests/convert_test.py -> build/bdist.linux-x86_64/wheel/./control/tests
copying build/lib/control/timeplot.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/phaseplot.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/pzmap.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/lti.py -> build/bdist.linux-x86_64/wheel/./control
creating build/bdist.linux-x86_64/wheel/control/flatsys
copying build/lib/control/flatsys/bezier.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/linflat.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/__init__.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/poly.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/systraj.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/basis.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/bspline.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/flatsys/flatsys.py -> build/bdist.linux-x86_64/wheel/./control/flatsys
copying build/lib/control/modelsimp.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/freqplot.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/iosys.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/canonical.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/passivity.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/delay.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/robust.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/descfcn.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/nlsys.py -> build/bdist.linux-x86_64/wheel/./control
copying build/lib/control/ctrlutil.py -> build/bdist.linux-x86_64/wheel/./control
running install_egg_info
Copying control.egg-info to build/bdist.linux-x86_64/wheel/./control-0.10.2-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/control-0.10.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-0vo916l3/control-0.10.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'control/__init__.py'
adding 'control/_version.py'
adding 'control/bdalg.py'
adding 'control/canonical.py'
adding 'control/config.py'
adding 'control/ctrlplot.py'
adding 'control/ctrlutil.py'
adding 'control/delay.py'
adding 'control/descfcn.py'
adding 'control/dtime.py'
adding 'control/exception.py'
adding 'control/frdata.py'
adding 'control/freqplot.py'
adding 'control/grid.py'
adding 'control/iosys.py'
adding 'control/lti.py'
adding 'control/margins.py'
adding 'control/mateqn.py'
adding 'control/modelsimp.py'
adding 'control/nichols.py'
adding 'control/nlsys.py'
adding 'control/optimal.py'
adding 'control/passivity.py'
adding 'control/phaseplot.py'
adding 'control/pzmap.py'
adding 'control/rlocus.py'
adding 'control/robust.py'
adding 'control/sisotool.py'
adding 'control/statefbk.py'
adding 'control/statesp.py'
adding 'control/stochsys.py'
adding 'control/sysnorm.py'
adding 'control/timeplot.py'
adding 'control/timeresp.py'
adding 'control/xferfcn.py'
adding 'control/bench/time_freqresp.py'
adding 'control/flatsys/__init__.py'
adding 'control/flatsys/basis.py'
adding 'control/flatsys/bezier.py'
adding 'control/flatsys/bspline.py'
adding 'control/flatsys/flatsys.py'
adding 'control/flatsys/linflat.py'
adding 'control/flatsys/poly.py'
adding 'control/flatsys/systraj.py'
adding 'control/matlab/__init__.py'
adding 'control/matlab/timeresp.py'
adding 'control/matlab/wrappers.py'
adding 'control/tests/__init__.py'
adding 'control/tests/bdalg_test.py'
adding 'control/tests/bspline_test.py'
adding 'control/tests/canonical_test.py'
adding 'control/tests/config_test.py'
adding 'control/tests/conftest.py'
adding 'control/tests/convert_test.py'
adding 'control/tests/ctrlplot_test.py'
adding 'control/tests/ctrlutil_test.py'
adding 'control/tests/delay_test.py'
adding 'control/tests/descfcn_test.py'
adding 'control/tests/discrete_test.py'
adding 'control/tests/docstrings_test.py'
adding 'control/tests/flatsys_test.py'
adding 'control/tests/frd_test.py'
adding 'control/tests/freqplot_test.py'
adding 'control/tests/freqresp_test.py'
adding 'control/tests/input_element_int_test.py'
adding 'control/tests/interconnect_test.py'
adding 'control/tests/iosys_test.py'
adding 'control/tests/kwargs_test.py'
adding 'control/tests/lti_test.py'
adding 'control/tests/margin_test.py'
adding 'control/tests/mateqn_test.py'
adding 'control/tests/matlab2_test.py'
adding 'control/tests/matlab_test.py'
adding 'control/tests/minreal_test.py'
adding 'control/tests/modelsimp_test.py'
adding 'control/tests/namedio_test.py'
adding 'control/tests/nichols_test.py'
adding 'control/tests/nlsys_test.py'
adding 'control/tests/nyquist_test.py'
adding 'control/tests/optimal_test.py'
adding 'control/tests/passivity_test.py'
adding 'control/tests/phaseplot_test.py'
adding 'control/tests/pzmap_test.py'
adding 'control/tests/response_test.py'
adding 'control/tests/rlocus_test.py'
adding 'control/tests/robust_test.py'
adding 'control/tests/sisotool_test.py'
adding 'control/tests/slycot_convert_test.py'
adding 'control/tests/statefbk_test.py'
adding 'control/tests/statesp_test.py'
adding 'control/tests/stochsys_test.py'
adding 'control/tests/sysnorm_test.py'
adding 'control/tests/timebase_test.py'
adding 'control/tests/timeplot_test.py'
adding 'control/tests/timeresp_test.py'
adding 'control/tests/trdata_test.py'
adding 'control/tests/type_conversion_test.py'
adding 'control/tests/xferfcn_input_test.py'
adding 'control/tests/xferfcn_test.py'
adding 'control-0.10.2.dist-info/licenses/LICENSE'
adding 'control-0.10.2.dist-info/METADATA'
adding 'control-0.10.2.dist-info/WHEEL'
adding 'control-0.10.2.dist-info/top_level.txt'
adding 'control-0.10.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built control-0.10.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for control-0.10.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed control-0.10.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/86q49dswblvvbmax73jk2dd700zzhh4m-python3.14-control-0.10.2
checking for references to /build/ in /nix/store/86q49dswblvvbmax73jk2dd700zzhh4m-python3.14-control-0.10.2...
patching script interpreter paths in /nix/store/86q49dswblvvbmax73jk2dd700zzhh4m-python3.14-control-0.10.2
stripping (with command strip and flags -S -p) in  /nix/store/86q49dswblvvbmax73jk2dd700zzhh4m-python3.14-control-0.10.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/7zhhzd3p208i400gmp3k9986qknqs1cm-python3.14-control-0.10.2-dist
checking for references to /build/ in /nix/store/7zhhzd3p208i400gmp3k9986qknqs1cm-python3.14-control-0.10.2-dist...
patching script interpreter paths in /nix/store/7zhhzd3p208i400gmp3k9986qknqs1cm-python3.14-control-0.10.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: control
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
Matplotlib created a temporary cache directory at /build/matplotlib-8w4omwoq because there was an issue with the default path ({configdir}); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in pa>
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=doc/test_sphinxdocs.py
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: timeout-2.4.0
collected 4312 items                                                           

control/tests/bdalg_test.py ............................................ [  1%]
....                                                                     [  1%]
control/tests/bspline_test.py .......                                    [  1%]
control/tests/canonical_test.py .......sssssssss..sssssss.               [  1%]
control/tests/config_test.py ..........................                  [  2%]
control/tests/convert_test.py ........ss.                                [  2%]
control/tests/ctrlplot_test.py ...................ss.................... [  3%]
...............................................................F         [  5%]
control/tests/ctrlutil_test.py ...........                               [  5%]
control/tests/delay_test.py .................................            [  6%]
control/tests/descfcn_test.py ........                                   [  6%]
control/tests/discrete_test.py ......................................... [  7%]
.............................................                            [  8%]
control/tests/docstrings_test.py ....................................... [  9%]
....                                                                     [  9%]
control/tests/flatsys_test.py ..........x............................... [ 10%]
..                                                                       [ 10%]
control/tests/frd_test.py .............................................. [ 11%]
.ss........s..                                                           [ 11%]
control/tests/freqplot_test.py ......................................... [ 12%]
....ss......ss..ss..ss.................                                  [ 13%]
control/tests/freqresp_test.py ..ss..................................... [ 14%]
..x........                                                              [ 14%]
control/tests/input_element_int_test.py .....                            [ 14%]
control/tests/interconnect_test.py ...........x......................... [ 15%]
.                                                                        [ 15%]
control/tests/iosys_test.py ............................................ [ 16%]
........................................................................ [ 18%]
................................................                         [ 19%]
control/tests/kwargs_test.py ........................................... [ 20%]
.......................                                                  [ 21%]
control/tests/lti_test.py .....s........................................ [ 22%]
..................................s..s..s..s..s..s..s..s..s..s..s..s..s. [ 23%]
.s..s..s..s..s..s..s.............................s..s..s..s..s..s..s..s. [ 25%]
.s..s..s..s..s..s..s..s..s..s..s..s..................................... [ 27%]
..........                                                               [ 27%]
control/tests/margin_test.py ........................................... [ 28%]
...................                                                      [ 28%]
control/tests/mateqn_test.py ..s.ss........                              [ 29%]
control/tests/matlab2_test.py .......ss.                                 [ 29%]
control/tests/matlab_test.py .................................ssss...... [ 30%]
.s..........s.....                                                       [ 30%]
control/tests/minreal_test.py sss                                        [ 30%]
control/tests/modelsimp_test.py s..........ss....................        [ 31%]
control/tests/namedio_test.py ....................                       [ 32%]
control/tests/nichols_test.py .......                                    [ 32%]
control/tests/nlsys_test.py .............                                [ 32%]
control/tests/nyquist_test.py F.................X.....                   [ 33%]
control/tests/optimal_test.py ...s..................................xxxx [ 34%]
xx......                                                                 [ 34%]
control/tests/passivity_test.py .............                            [ 34%]
control/tests/phaseplot_test.py .........................                [ 35%]
control/tests/pzmap_test.py .......................                      [ 35%]
control/tests/response_test.py .........                                 [ 35%]
control/tests/rlocus_test.py ........................................... [ 36%]
..............................s......                                    [ 37%]
control/tests/robust_test.py ssssssssssss                                [ 38%]
control/tests/sisotool_test.py ssss..................................... [ 39%]
..........................................                               [ 40%]
control/tests/slycot_convert_test.py sssssssssssssssssssssssssssssssssss [ 40%]
sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss        [ 42%]
control/tests/statefbk_test.py ...........ssssss...ssss..............x.. [ 43%]
x..s.................................                                    [ 44%]
control/tests/statesp_test.py ...........................s...s..s....sss [ 45%]
sssssssssssssssssss...........s..........................sssss.sssss.sss [ 46%]
ss.sssss..sssss.sssss.sssss.sssss..sssss.sssss.sssss.sssss..sssss.sssss. [ 48%]
sssss.sssss............................................................. [ 50%]
........................................................................ [ 51%]
........................................................................ [ 53%]
........................................................................ [ 55%]
........................................................................ [ 56%]
........................................................................ [ 58%]
........................................................................ [ 60%]
........................................................................ [ 61%]
........................................................................ [ 63%]
........................................................................ [ 65%]
..............sssss..........x....                                       [ 65%]
control/tests/stochsys_test.py ...........................               [ 66%]
control/tests/sysnorm_test.py ....                                       [ 66%]
control/tests/timebase_test.py ......................................... [ 67%]
........................................................................ [ 69%]
........................................................................ [ 70%]
........................................................................ [ 72%]
........................................................................ [ 74%]
...........................................................              [ 75%]
control/tests/timeplot_test.py ................................s........ [ 76%]
..................s......s.........                                      [ 77%]
control/tests/timeresp_test.py ..................................ssss... [ 78%]
.......ssss....................................s........................ [ 80%]
.s.s........s.s........s.s.s......s.s........s.s........s.s........s.s.s [ 81%]
......s.s........s.s........s.s........s.s.s......s.s............s.s.s.s [ 83%]
.s.s.s.s.s..........................s....                                [ 84%]
control/tests/trdata_test.py ........................                    [ 84%]
control/tests/type_conversion_test.py .................................. [ 85%]
........................................................................ [ 87%]
........................................................................ [ 89%]
........................................................................ [ 90%]
........................................................................ [ 92%]
...........................                                              [ 93%]
control/tests/xferfcn_input_test.py .................................... [ 93%]
........................................................................ [ 95%]
............................................                             [ 96%]
control/tests/xferfcn_test.py ....s..................................... [ 97%]
..................s..s.s................................................ [ 99%]
...................................                                      [100%]

=================================== FAILURES ===================================
___________________________ test_pole_zero_subplots ____________________________

savefig = False

    def test_pole_zero_subplots(savefig=False):
        ax_array = ct.pole_zero_subplots(2, 1, grid=[True, False])
        sys1 = ct.tf([1, 2], [1, 2, 3], name='sys1')
        sys2 = ct.tf([1, 0.2], [1, 1, 3, 1, 1], name='sys2')
        ct.root_locus_plot([sys1, sys2], ax=ax_array[0, 0])
        cplt = ct.root_locus_plot([sys1, sys2], ax=ax_array[1, 0])
>       with pytest.warns(UserWarning, match="Tight layout not applied"):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
E        Emitted warnings: [].

control/tests/ctrlplot_test.py:751: Failed
------------------------------ Captured log call -------------------------------
WARNING  matplotlib.axes._base:_base.py:2125 Ignoring fixed x limits to fulfill fixed data aspect with adjustable data limits.
WARNING  matplotlib.axes._base:_base.py:2125 Ignoring fixed x limits to fulfill fixed data aspect with adjustable data limits.
______________________________ test_nyquist_basic ______________________________

    def test_nyquist_basic():
        # Simple Nyquist plot
        sys = ct.rss(5, 1, 1)
        N_sys = ct.nyquist_response(sys)
        assert _Z(sys) == N_sys + _P(sys)
    
        # Previously identified bug
        #
        # This example has an open loop pole at -0.06 and a closed loop pole at
        # 0.06, so if you use an indent_radius of larger than 0.12, then the
        # encirclements computed by nyquist_plot() will not properly predict
        # stability.  A new warning messages was added to catch this case.
        #
        A = np.array([
            [-3.56355873, -1.22980795, -1.5626527 , -0.4626829 , -0.16741484],
            [-8.52361371, -3.60331459, -3.71574266, -0.43839201,  0.41893656],
            [-2.50458726, -0.72361335, -1.77795489, -0.4038419 ,  0.52451147],
            [-0.281183  ,  0.23391825,  0.19096003, -0.9771515 ,  0.66975606],
            [-3.04982852, -1.1091943 , -1.40027242, -0.1974623 , -0.78930791]])
        B = np.array([[-0.], [-1.42827213], [ 0.76806551], [-1.07987454], [0.]])
        C = np.array([[-0.,  0.35557249,  0.35941791, -0., -1.42320969]])
        D = np.array([[0]])
        sys = ct.ss(A, B, C, D)
    
        # With a small indent_radius, all should be fine
        N_sys = ct.nyquist_response(sys, indent_radius=0.001)
        assert _Z(sys) == N_sys + _P(sys)
    
        # With a larger indent_radius, we get a warning message + wrong answer
        with pytest.warns() as rec:
            N_sys = ct.nyquist_response(sys, indent_radius=0.2)
            assert _Z(sys) != N_sys + _P(sys)
>       assert len(rec) == 2
E       assert 11 == 2
E        +  where 11 = len(WarningsChecker(record=True))

control/tests/nyquist_test.py:74: AssertionError
=============================== warnings summary ===============================
control/tests/bdalg_test.py: 19 warnings
control/tests/canonical_test.py: 2 warnings
control/tests/config_test.py: 1 warning
control/tests/convert_test.py: 6 warnings
control/tests/ctrlplot_test.py: 74 warnings
control/tests/frd_test.py: 6 warnings
control/tests/freqplot_test.py: 38 warnings
control/tests/freqresp_test.py: 2 warnings
control/tests/interconnect_test.py: 39 warnings
control/tests/iosys_test.py: 52 warnings
control/tests/kwargs_test.py: 18 warnings
control/tests/margin_test.py: 8 warnings
control/tests/matlab_test.py: 10 warnings
control/tests/modelsimp_test.py: 2 warnings
control/tests/namedio_test.py: 6 warnings
control/tests/nyquist_test.py: 22 warnings
control/tests/response_test.py: 8 warnings
control/tests/rlocus_test.py: 120 warnings
control/tests/sisotool_test.py: 794 warnings
control/tests/statefbk_test.py: 164 warnings
control/tests/statesp_test.py: 67 warnings
control/tests/stochsys_test.py: 1 warning
control/tests/timebase_test.py: 30 warnings
control/tests/timeresp_test.py: 2 warnings
control/tests/type_conversion_test.py: 6 warnings
  /build/source/control/statesp.py:264: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    A.shape = (0, 0)

control/tests/bdalg_test.py: 19 warnings
control/tests/canonical_test.py: 2 warnings
control/tests/config_test.py: 1 warning
control/tests/convert_test.py: 6 warnings
control/tests/ctrlplot_test.py: 74 warnings
control/tests/frd_test.py: 6 warnings
control/tests/freqplot_test.py: 38 warnings
control/tests/freqresp_test.py: 2 warnings
control/tests/interconnect_test.py: 39 warnings
control/tests/iosys_test.py: 52 warnings
control/tests/kwargs_test.py: 18 warnings
control/tests/margin_test.py: 8 warnings
control/tests/matlab_test.py: 10 warnings
control/tests/modelsimp_test.py: 2 warnings
control/tests/namedio_test.py: 6 warnings
control/tests/nyquist_test.py: 22 warnings
control/tests/response_test.py: 8 warnings
control/tests/rlocus_test.py: 120 warnings
control/tests/sisotool_test.py: 794 warnings
control/tests/statefbk_test.py: 164 warnings
control/tests/statesp_test.py: 67 warnings
control/tests/stochsys_test.py: 1 warning
control/tests/timebase_test.py: 30 warnings
control/tests/timeresp_test.py: 2 warnings
control/tests/type_conversion_test.py: 6 warnings
  /build/source/control/statesp.py:265: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    B.shape = (0, self.ninputs)

control/tests/bdalg_test.py: 19 warnings
control/tests/canonical_test.py: 2 warnings
control/tests/config_test.py: 1 warning
control/tests/convert_test.py: 6 warnings
control/tests/ctrlplot_test.py: 74 warnings
control/tests/frd_test.py: 6 warnings
control/tests/freqplot_test.py: 38 warnings
control/tests/freqresp_test.py: 2 warnings
control/tests/interconnect_test.py: 39 warnings
control/tests/iosys_test.py: 52 warnings
control/tests/kwargs_test.py: 18 warnings
control/tests/margin_test.py: 8 warnings
control/tests/matlab_test.py: 10 warnings
control/tests/modelsimp_test.py: 2 warnings
control/tests/namedio_test.py: 6 warnings
control/tests/nyquist_test.py: 22 warnings
control/tests/response_test.py: 8 warnings
control/tests/rlocus_test.py: 120 warnings
control/tests/sisotool_test.py: 794 warnings
control/tests/statefbk_test.py: 164 warnings
control/tests/statesp_test.py: 65 warnings
control/tests/stochsys_test.py: 1 warning
control/tests/timebase_test.py: 30 warnings
control/tests/timeresp_test.py: 2 warnings
control/tests/type_conversion_test.py: 6 warnings
  /build/source/control/statesp.py:266: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    C.shape = (self.noutputs, 0)

control/tests/ctrlplot_test.py::test_plot_ax_processing[None-phase_plane_plot]
  /build/source/control/tests/ctrlplot_test.py:166: UserWarning: ct.phase_plane_plot returns nonstandard lines
    warnings.warn("ct.phase_plane_plot returns nonstandard lines")

control/tests/ctrlplot_test.py: 24 warnings
control/tests/kwargs_test.py: 12 warnings
control/tests/phaseplot_test.py: 34 warnings
  /build/source/control/nlsys.py:1782: ComplexWarning: Casting complex values to real discards the imaginary part
    y[:, i] = sys._out(t, soln.y[:, i], u[:, i])

control/tests/ctrlplot_test.py: 24 warnings
control/tests/kwargs_test.py: 12 warnings
control/tests/phaseplot_test.py: 120 warnings
  /nix/store/if8khkmgxckc8569smhxjy1v5zvvbyb0-python3.14-matplotlib-3.11.0/lib/python3.14/site-packages/matplotlib/cbook.py:1810: ComplexWarning: Casting complex values to real discards the imaginary part
    return math.isfinite(val)

control/tests/ctrlplot_test.py: 24 warnings
control/tests/kwargs_test.py: 12 warnings
control/tests/phaseplot_test.py: 120 warnings
  /nix/store/if8khkmgxckc8569smhxjy1v5zvvbyb0-python3.14-matplotlib-3.11.0/lib/python3.14/site-packages/matplotlib/cbook.py:1407: ComplexWarning: Casting complex values to real discards the imaginary part
    return np.asanyarray(x, float)

control/tests/ctrlplot_test.py: 24 warnings
control/tests/kwargs_test.py: 12 warnings
control/tests/phaseplot_test.py: 120 warnings
  /nix/store/if8khkmgxckc8569smhxjy1v5zvvbyb0-python3.14-matplotlib-3.11.0/lib/python3.14/site-packages/matplotlib/transforms.py:1913: ComplexWarning: Casting complex values to real discards the imaginary part
    return affine_transform(values, mtx)

control/tests/descfcn_test.py::test_saturation_describing_function
control/tests/descfcn_test.py::test_saturation_describing_function
control/tests/descfcn_test.py::test_saturation_describing_function
control/tests/descfcn_test.py::test_saturation_describing_function
control/tests/descfcn_test.py::test_saturation_describing_function
control/tests/descfcn_test.py::test_describing_function[fcn0-0-10]
control/tests/descfcn_test.py::test_describing_function[fcn1-1-10]
control/tests/descfcn_test.py::test_describing_function[fcn2-3-10]
control/tests/descfcn_test.py::test_describing_function_exceptions
  /build/source/control/descfcn.py:192: DeprecationWarning: Setting the shape on a NumPy array has been deprecated in NumPy 2.5.
  As an alternative, you can create a new view using np.reshape (with copy=False if needed).
    df.shape = (-1, )           # as a 1D array

control/tests/statesp_test.py::test_convenience_aliases
  /build/source/control/timeresp.py:2015: UserWarning: System has direct feedthrough: `D != 0`. The infinite impulse at `t=0` does not appear in the output.
  Results may be meaningless!
    warnings.warn("System has direct feedthrough: `D != 0`. The "

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=================================== XPASSES ====================================
=========================== short test summary info ============================
SKIPPED [4] control/tests/canonical_test.py:247: slycot not installed
SKIPPED [4] control/tests/canonical_test.py:272: slycot not installed
SKIPPED [1] control/tests/canonical_test.py:303: slycot not installed
SKIPPED [1] control/tests/canonical_test.py:326: slycot not installed
SKIPPED [2] control/tests/canonical_test.py:333: slycot not installed
SKIPPED [2] control/tests/canonical_test.py:393: slycot not installed
SKIPPED [2] control/tests/canonical_test.py:412: slycot not installed
SKIPPED [1] control/tests/convert_test.py:217: slycot not installed
SKIPPED [1] control/tests/convert_test.py:228: slycot not installed
SKIPPED [1] control/tests/ctrlplot_test.py:282: labels not implemented for <function describing_function_plot at 0x7fffd5d7d2d0>
SKIPPED [1] control/tests/ctrlplot_test.py:282: labels not implemented for <function phase_plane_plot at 0x7fffd5d7f320>
SKIPPED [1] control/tests/frd_test.py:570: slycot not installed
SKIPPED [1] control/tests/frd_test.py:595: slycot not installed
SKIPPED [1] control/tests/frd_test.py:824: pandas not installed
SKIPPED [2] control/tests/freqplot_test.py:482: line label override not yet implemented
SKIPPED [6] control/tests/freqplot_test.py:515: MIMO not implemented for Nyquist/Nichols
SKIPPED [1] control/tests/freqresp_test.py:63: slycot not installed
SKIPPED [1] control/tests/freqresp_test.py:73: slycot not installed
SKIPPED [1] control/tests/lti_test.py:62: slycot not installed
SKIPPED [40] control/tests/lti_test.py:234: Conversion of MIMO systems to transfer functions requires slycot.
SKIPPED [1] control/tests/mateqn_test.py:91: slycot not installed
SKIPPED [1] control/tests/mateqn_test.py:118: slycot not installed
SKIPPED [1] control/tests/mateqn_test.py:132: slycot not installed
SKIPPED [1] control/tests/matlab2_test.py:200: skipping test_check_convert_shape, need to update test
SKIPPED [1] control/tests/matlab2_test.py:271: need to update test
SKIPPED [1] control/tests/matlab_test.py:490: slycot not installed
SKIPPED [1] control/tests/matlab_test.py:497: slycot not installed
SKIPPED [1] control/tests/matlab_test.py:504: slycot not installed
SKIPPED [1] control/tests/matlab_test.py:512: slycot not installed
SKIPPED [1] control/tests/matlab_test.py:555: slycot not installed
SKIPPED [1] control/tests/matlab_test.py:699: slycot not installed
SKIPPED [1] control/tests/minreal_test.py:39: slycot not installed
SKIPPED [1] control/tests/minreal_test.py:87: slycot not installed
SKIPPED [1] control/tests/minreal_test.py:107: slycot not installed
SKIPPED [1] control/tests/modelsimp_test.py:23: slycot not installed
SKIPPED [1] control/tests/modelsimp_test.py:393: slycot not installed
SKIPPED [1] control/tests/modelsimp_test.py:434: slycot not installed
SKIPPED [1] control/tests/optimal_test.py:106: slycot not installed
SKIPPED [1] control/tests/rlocus_test.py:120: Requires the zoom toolbar
SKIPPED [1] control/tests/robust_test.py:13: slycot not installed
SKIPPED [1] control/tests/robust_test.py:35: slycot not installed
SKIPPED [1] control/tests/robust_test.py:74: slycot not installed
SKIPPED [1] control/tests/robust_test.py:91: slycot not installed
SKIPPED [1] control/tests/robust_test.py:108: slycot not installed
SKIPPED [1] control/tests/robust_test.py:125: slycot not installed
SKIPPED [1] control/tests/robust_test.py:152: slycot not installed
SKIPPED [1] control/tests/robust_test.py:184: slycot not installed
SKIPPED [1] control/tests/robust_test.py:216: slycot not installed
SKIPPED [1] control/tests/robust_test.py:248: slycot not installed
SKIPPED [1] control/tests/robust_test.py:310: slycot not installed
SKIPPED [1] control/tests/robust_test.py:333: slycot not installed
SKIPPED [1] control/tests/sisotool_test.py:49: Requires the zoom toolbar
SKIPPED [2] control/tests/sisotool_test.py:129: Requires the zoom toolbar
SKIPPED [1] control/tests/sisotool_test.py:148: Requires the zoom toolbar
SKIPPED [50] control/tests/slycot_convert_test.py:65: slycot not installed
SKIPPED [50] control/tests/slycot_convert_test.py:127: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:131: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:147: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:164: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:180: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:196: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:212: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:321: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:348: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:368: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:382: slycot not installed
SKIPPED [1] control/tests/statefbk_test.py:560: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:180: obsolete test
SKIPPED [1] control/tests/statesp_test.py:232: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:262: slycot not installed
SKIPPED [3] control/tests/statesp_test.py:409: slycot not installed
SKIPPED [3] control/tests/statesp_test.py:484: slycot not installed
SKIPPED [8] control/tests/statesp_test.py:559: slycot not installed
SKIPPED [6] control/tests/statesp_test.py:578: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:602: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:621: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:722: slycot not installed
SKIPPED [80] control/tests/statesp_test.py:903: slycot required for MIMO dcgain
SKIPPED [2] control/tests/statesp_test.py:1517: slycot not installed
SKIPPED [1] control/tests/statesp_test.py:1525: slycot not installed
SKIPPED [2] control/tests/statesp_test.py:1534: slycot not installed
SKIPPED [1] control/tests/timeplot_test.py:77: impulse response not implemented for nlsys
SKIPPED [1] control/tests/timeplot_test.py:240: slycot not installed
SKIPPED [1] control/tests/timeplot_test.py:374: slycot not installed
SKIPPED [4] control/tests/timeresp_test.py:437: test system does not settle
SKIPPED [4] control/tests/timeresp_test.py:450: slycot not installed
SKIPPED [1] control/tests/timeresp_test.py:802: slycot not installed
SKIPPED [24] control/tests/timeresp_test.py:896: slycot not installed
SKIPPED [3] control/tests/timeresp_test.py:929: No continuous forced_response without time vector.
SKIPPED [9] control/tests/timeresp_test.py:1056: Conversion of MIMO systems to transfer functions requires slycot.
SKIPPED [1] control/tests/timeresp_test.py:1239: pandas not installed
SKIPPED [1] control/tests/xferfcn_test.py:88: outdated test
SKIPPED [1] control/tests/xferfcn_test.py:1000: slycot not installed
SKIPPED [2] control/tests/xferfcn_test.py:1042: .__matmul__ not implemented
XFAIL control/tests/flatsys_test.py::TestFlatSys::test_kinematic_car[basis3] - system is open loop unstable => errors can build
XFAIL control/tests/freqresp_test.py::test_dcgain_consistency - statesp evaluation at poles not fully implemented
XFAIL control/tests/interconnect_test.py::test_interconnect_implicit[3] - slycot not installed
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-None-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-zero-xfail] - optimization fails to converge
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-3-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[shooting-5-input-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-3-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/optimal_test.py::test_optimal_doc[collocation-5-u0-endpoint] - optimization does not converge to endpoint
XFAIL control/tests/statefbk_test.py::TestStatefbk::testLQR_warning - warning not implemented
XFAIL control/tests/statefbk_test.py::TestStatefbk::testDLQR_warning - warning not implemented
XFAIL control/tests/statesp_test.py::test_tf2ss_unstable[slycot] - slycot not installed
XPASS control/tests/nyquist_test.py::test_nyquist_legacy - updated code avoids warning
FAILED control/tests/ctrlplot_test.py::test_pole_zero_subplots - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emi...
FAILED control/tests/nyquist_test.py::test_nyquist_basic - assert 11 == 2
= 2 failed, 3913 passed, 384 skipped, 12 xfailed, 1 xpassed, 5038 warnings in 73.22s (0:01:13) =
```
### Additional context

Same package in python313Package and python312Package also failed to build and outputs are mostly the same (failing pytest). python313Package.control failed hydra build job: https://hydra.nixos.org/build/336794712. python312Package.control doesn't have a failed hydra build job, but seems that is because hydra stoped building it since 2025-11-13.

Could be some upstream error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3-cachyos, NixOS, 26.11 (Zokor), 26.11.20260713.6cdc7fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/8jllsga98xcrncrn7y12ww7yn7fv78k0-source`

### Notify maintainers

@Peter3579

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543718
