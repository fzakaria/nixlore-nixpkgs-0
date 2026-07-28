From: "abhishek1297" <abhishek1297@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conduit: Fails on several issues
Date: Tue, 28 Jul 2026 16:56:48 +0000
Message-ID: <546754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546754
X-GitHub-Login: abhishek1297
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using `python3Packages.conduit-mpi`, several build/post-installation issues prevent downstream CMake and Python packages from properly utilizing it:

1. **Missing `__init__.py`**: The installed Python site-packages directory is missing the `conduit/__init__.py` entry point, which causes standard Python imports to fail.
2. **`conduit_python.so` looks private**: The installed `site-packages/conduit/conduit_python.so` is not linked to the `site-packages/_install/lib/libconduit_*.so` files. Preferably, better to make them as shared `BUILD_SHARED_LIBS` should be set.
3. **Leaked `/build/...` paths in CMake exports**: The generated CMake config files installed under `$out/lib/python3.x/site-packages/_install/lib/cmake/conduit/*.cmake` retain sandbox build paths (e.g., `/build/source/build/lib...`). This breaks downstream `find_package(Conduit)` calls. Moreover, Inside `ConduitConfig.cmake`, `CONDUIT_USE_MPI` is assigned a temporary build directory path instead of a standard CMake boolean (`ON`/`OFF` or `TRUE`/`FALSE`), which is strange.
4. **Missing Dependencies support**: Fortran bindings (`ENABLE_FORTRAN`), HDF5 (`ENABLE_HDF5`), etc. are currently not exposed or configurable in the package recipe, which is a blocker for HPC packages.

### Additional context

As I am not proficient in Nix, I really cannot understand what possibly changes in Nix installations for conduit-mpi.  As a temporary workaround, I am currently using the following overlay in my flake to manually patch the paths, insert the missing init file, etc. :
```nix
overlays = [
  (final: prev: {
    # TODO: Remove the following line after the stable release of conduit 0.9.7 in nixos-26.11
    conduit = final.callPackage "${nixpkgs-unstable}/pkgs/by-name/co/conduit/package.nix" { };
    python3Packages = prev.python3Packages.overrideScope (pyFinal: pyPrev: {
      conduit-mpi = 
        # TODO: Replace the following line after the stable release of conduit 0.9.7 in nixos-26.11
        # (pyPrev.conduit-mpi.override
        (pyFinal.callPackage "${nixpkgs-unstable}/pkgs/development/python-modules/conduit/default.nix"
        {
          mpiSupport = true;
        }).overrideAttrs (old: {
          nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
            final.gfortran
          ];
          # env = (old.env or {}) // {
          #  HOST_CONFIG = "${./conduit-config.cmake}";
          # };
          postInstall = (old.postInstall or "") + ''
            siteDir="$out/${final.python3.sitePackages}"
            cmakeDir="$siteDir/_install/lib/cmake/conduit"

            # 1. __init__.py is not installed for some reason?
            install -Dm644 \
              "src/libs/conduit/python/py_src/__init__.py" \
              "$siteDir/conduit/__init__.py"

            if [ -d "$cmakeDir" ]; then
              echo "Patching Conduit CMake files dynamically in $cmakeDir..."

              # 2. Build paths are pesisting after correct installations in cmake discovery files
              find "$cmakeDir" -name "*.cmake" -exec sed -i -E \
                "s|/build/[^'\"]*/build/lib[^'\"/]*|$siteDir|g" {} +

              # 3. CONDUIT_USE_MPI is storing a path instead of ON/OFF value
              sed -i -E 's|set\(CONDUIT_USE_MPI\s+"[^"]*"\)|set(CONDUIT_USE_MPI "ON")|g' \
                "$cmakeDir/ConduitConfig.cmake"
            fi
          '';
        });
    });
  })
];
```
### Steps to reproduce

Use this flake:
```nix
{
  description = "Reproducible example for python3Packages.conduit bugs";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      python = pkgs.python3;
      conduit-mpi = pkgs.python3Packages.conduit.override {
        mpiSupport = true;
      };
    in {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "conduit-mre-check";
        version = "0.1.0";
        buildInputs = [ conduit-mpi ];

        buildCommand = ''
          siteDir="${conduit-mpi}/${python.sitePackages}"
          cmakeDir="$siteDir/_install/lib/cmake/conduit"

          echo "=== Running Conduit MRE Validation Checks ==="

          # Check 1: Verify if __init__.py exists
          if [ ! -f "$siteDir/conduit/__init__.py" ]; then
            echo "FAIL: $siteDir/conduit/__init__.py does NOT exist!"
          else
            echo "PASS: __init__.py exists."
          fi
          python3 -c "import conduit; n = conduit.Node();" || true

          # Check 2: Check for leaked /build/ paths in CMake exported configs
          if grep -q "/build/" "$cmakeDir/ConduitConfig.cmake"; then
            echo "FAIL: Found temporary /build/ sandbox paths leaked inside $cmakeDir/ConduitConfig.cmake"
            grep "/build/" "$cmakeDir/ConduitConfig.cmake" | head -n 5
          else
            echo "PASS: No leaked build paths found in CMake configs."
          fi

          # Check 3: Check if CONDUIT_USE_MPI is set to a path instead of a boolean
          if grep -q 'set(CONDUIT_USE_MPI.*"/build/' "$cmakeDir/ConduitConfig.cmake"; then
            echo "FAIL: CONDUIT_USE_MPI is set to a build directory path instead of ON/OFF or boolean!"
            grep "CONDUIT_USE_MPI" "$cmakeDir/ConduitConfig.cmake"
          else
            echo "PASS: CONDUIT_USE_MPI is set properly."
          fi

          # Exit with error to ensure 'nix build' outputs the logs directly
          exit 1
        '';
      };
    };
}
```
### Expected behaviour

1. __init__.py should be installed through setup.py which is doing the cmake. python imports should work without issues.
2. conduit prefixes in *.cmake should point to the correct installation directory path.
3. `conduit_python.so` should not be a static lib. Preferably, should link against existing `_install/lib/*.so` libs
4. Add more cmakeFlags according to frequently used HPC dependencies such as fortran, hdf5, etc. (at least, these two as a start)

### Screenshots

_No response_

### Relevant log output
```console
_uncertain why `CONDUIT_USE_MPI` is working properly now. But, rest of is reproduced._

$ nix build -L
warning: creating lock file '/home/abhishek/tmp_conduit_nix/flake.lock': 
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/624af665418d3c65d544145b4d34ad696439570e?narHash=sha256-m0pDuRJG7EDo9ri%2B4Ksu83VsI%2BPlxNC9lNBfydejce4%3D' (2026-07-26)
conduit-mre-check> Using checkPhaseThreadLimitHook
conduit-mre-check> === Running Conduit MRE Validation Checks ===
conduit-mre-check> FAIL: /nix/store/ic4bbk1ag8pgigqdz6ki2kb3z8q7jjya-python3.14-conduit-0.9.7/lib/python3.14/site-packages/conduit/__init__.py does NOT exist!
conduit-mre-check> Traceback (most recent call last):
conduit-mre-check>   File "<string>", line 1, in <module>
conduit-mre-check>     import conduit; n = conduit.Node();
conduit-mre-check>                         ^^^^^^^^^^^^
conduit-mre-check> AttributeError: module 'conduit' has no attribute 'Node'
conduit-mre-check> FAIL: Found temporary /build/ sandbox paths leaked inside /nix/store/ic4bbk1ag8pgigqdz6ki2kb3z8q7jjya-python3.14-conduit-0.9.7/lib/python3.14/site-packages/_install/lib/cmake/conduit/ConduitConfig.cmake
conduit-mre-check> set(CONDUIT_INSTALL_PREFIX "/build/source/build/lib.linux-x86_64-cpython-314/_install")
conduit-mre-check> set(CONDUIT_PYTHON_MODULE_DIR "/build/source/build/lib.linux-x86_64-cpython-314/")
conduit-mre-check> PASS: CONDUIT_USE_MPI is set properly.
error: builder for '/nix/store/mwz1mynvl1wby9yxh4whsscdb2lqhx4a-conduit-mre-check-0.1.0.drv' failed with exit code 1
```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/diaj27rd2nzms2jmznb6g2961h6mlhjn-nix-info
copying path '/nix/store/diaj27rd2nzms2jmznb6g2961h6mlhjn-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-134-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.5`
 - nixpkgs: `/home/abhishek/.nix-defexpr/channels/nixpkgs`
```
### Notify maintainers

@GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546754
