From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.libmambapy
Date: Fri, 10 Oct 2025 14:45:37 +0000
Message-ID: <450697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450697
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build '<nixpkgs>' -A python313Packages.libmambapy

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/309883682#tabs-summary

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5y2f45kw8n5wkw97ia2pmpg178mphq1d-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/version_scheme.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation python3.13-libmambapy-2.3.2: WARNING: pattern setuptools.setup\(\) doesn't match anything in file 'libmambapy/setup.py'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TE>
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found nlohmann_json: /nix/store/j7nvp5651w4ibr4i2gl4dfx1gmjnvp1x-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found version "3.12.0")
-- Found Python: /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13 (found version "3.13.7") found components: Interpreter Development.Module
-- Performing Test HAS_FLTO_AUTO
-- Performing Test HAS_FLTO_AUTO - Success
-- Found pybind11: /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include (found version "3.0.1")
-- Configuring done (1.5s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025
    PYBIND11_PYTHONLIBS_OVERWRITE
    PYTHON_EXECUTABLE
    PYTHON_INCLUDE_DIR
    PYTHON_SITE_PACKAGES


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j14
[1/8] Copying libmambapy/ to build directory
[2/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/utils.cpp.o
FAILED: [code=1] libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/utils.cpp.o
/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ -DFMT_SHARED -DMAMBA_USE_INSTALL_PREFIX_AS_BASE -DSPDLOG_FMT_EXTERNAL -DSPDLOG_FWRITE_UNLOCKED -Dbin>
In file included from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/attr.h:14,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/class.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/pybind11.h:12,
                 from /build/source/libmambapy/src/libmambapy/bindings/utils.cpp:11:
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/utils.cpp:69:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [wi>
   69 |             .def(py::init(&enum_from_str<fmt::emphasis>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/utils.cpp:69:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/utils.cpp:89:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [wi>
   89 |             .def(py::init(&enum_from_str<fmt::terminal_color>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/utils.cpp:89:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
[3/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/bindings.cpp.o
[4/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/solver_libsolv.cpp.o
FAILED: [code=1] libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/solver_libsolv.cpp.o
/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ -DFMT_SHARED -DMAMBA_USE_INSTALL_PREFIX_AS_BASE -DSPDLOG_FMT_EXTERNAL -DSPDLOG_FWRITE_UNLOCKED -Dbin>
In file included from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/attr.h:14,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/class.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/pybind11.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/functional.h:12,
                 from /build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:9:
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:35:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Fu>
   35 |             .def(py::init(&enum_from_str<RepodataParser>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:35:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:42:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Fu>
   42 |             .def(py::init(&enum_from_str<MatchSpecParser>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:42:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:56:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Fu>
   56 |             .def(py::init(&enum_from_str<PackageTypes>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:56:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:70:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Fu>
   70 |             .def(py::init(&enum_from_str<LogLevel>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/solver_libsolv.cpp:70:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
[5/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/specs.cpp.o
FAILED: [code=1] libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/specs.cpp.o
/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ -DFMT_SHARED -DMAMBA_USE_INSTALL_PREFIX_AS_BASE -DSPDLOG_FMT_EXTERNAL -DSPDLOG_FWRITE_UNLOCKED -Dbin>
In file included from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/attr.h:14,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/class.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/pybind11.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/src/libmambapy/bindings/specs.cpp:7:
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:84:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [wi>
   84 |             .def(py::init(&enum_from_str<KnownPlatform>))
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:84:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:94:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [wi>
   94 |             .def(py::init(&enum_from_str<NoArchType>))
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:94:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:105:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [w>
  105 |             .def(py::init(&enum_from_str<CondaURL::Credentials>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:105:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:325:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [w>
  325 |             .def(py::init(&enum_from_str<UnresolvedChannel::Type>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:325:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:443:26:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) [w>
  443 |             .def(py::init(&enum_from_str<Channel::Match>));
      |                  ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/specs.cpp:443:26:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
[6/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/legacy.cpp.o
FAILED: [code=1] libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/legacy.cpp.o
/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ -DFMT_SHARED -DMAMBA_USE_INSTALL_PREFIX_AS_BASE -DSPDLOG_FMT_EXTERNAL -DSPDLOG_FWRITE_UNLOCKED -Dbin>
In file included from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/attr.h:14,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/class.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/pybind11.h:12,
                 from /nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/functional.h:12,
                 from /build/source/libmambapy/src/libmambapy/bindings/legacy.cpp:11:
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/legacy.cpp:1491:22:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) >
 1491 |         .def(py::init(&mambapy::enum_from_str<QueryType>))
      |              ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/legacy.cpp:1491:22:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h: In instantiation of ‘static pybind11::handle pybind11::type::handle_of() [wi>
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/detail/../pytypes.h:1583:39:   required from ‘static pybind11::type pybind11::type::>
 1583 |         return type(type::handle_of<T>(), borrowed_t{});
      |                     ~~~~~~~~~~~~~~~~~~^~
/build/source/libmambapy/src/libmambapy/bindings/legacy.cpp:1501:22:   recursively required by substitution of ‘template<class Func, class Ret> Ret pybind11::init(Func&&) >
 1501 |         .def(py::init(&mambapy::enum_from_str<QueryResultFormat>));
      |              ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libmambapy/src/libmambapy/bindings/legacy.cpp:1501:22:   required from here
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: error: static assertion failed: py::type::of<T> only supports the ca>
 2342 |     static_assert(std::is_base_of<detail::type_caster_generic, detail::make_caster<T>>::value,
      |                                                                                         ^~~~~
/nix/store/hcqbb2p0av1v38mrc7wkdg0z1q14rihn-python3.13-pybind11-3.0.1/include/pybind11/cast.h:2342:89: note: ‘std::integral_constant<bool, false>::value’ evaluates to false
[7/8] Building CXX object libmambapy/CMakeFiles/bindings.dir/src/libmambapy/bindings/solver.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/npsan903n6s1f30nrip3fvqkmx8fxwgg-source`

### Notify maintainers

@EricTheMagician

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450697
