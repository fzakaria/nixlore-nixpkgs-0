From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openturns
Date: Sat, 17 Jan 2026 00:34:15 +0000
Message-ID: <480860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480860
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build openturns on master, ex. `nix build github:NixOS/nixpkgs#openturns`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/319451626

### Relevant log output

```console
-- Configuring done (4.7s)
CMake Error in lib/src/CMakeLists.txt:
  Imported target "Pagmo::pagmo" includes non-existent path

    "/nix/store/0vqnbn6cr4qq4rb4r5r96pcajg4yf3dh-pagmo2-2.19.1/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in lib/src/CMakeLists.txt:
  Imported target "Pagmo::pagmo" includes non-existent path

    "/nix/store/0vqnbn6cr4qq4rb4r5r96pcajg4yf3dh-pagmo2-2.19.1/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done (1.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    SWIG_COMPILE_FLAGS
    USE_SPHINX


CMake Generate step failed.  Build files cannot be regenerated correctly.
```

### Additional context

I believe this is caused by #478360, which added the `dev` output to `pagmo2`.

CMake is looking for the `pagmo2`'s include headers in its main output at `/nix/store/0vqnbn6cr4qq4rb4r5r96pcajg4yf3dh-pagmo2-2.19.1`, but now the include headers live in the dev output at `/nix/store/3zzmhvfk7bc547hxzbmz2qym5qwnk5ni-pagmo2-2.19.1-dev`. 

It looks like this snippet from `/nix/store/3zzmhvfk7bc547hxzbmz2qym5qwnk5ni-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake` is responsible:

```cmake
# The installation prefix configured by this project.
set(_IMPORT_PREFIX "/nix/store/0vqnbn6cr4qq4rb4r5r96pcajg4yf3dh-pagmo2-2.19.1")

# Create imported target Pagmo::pagmo
add_library(Pagmo::pagmo SHARED IMPORTED)

set_target_properties(Pagmo::pagmo PROPERTIES
  INTERFACE_COMPILE_FEATURES "cxx_std_17"
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
  INTERFACE_LINK_LIBRARIES "Threads::Threads;Boost::boost;Boost::serialization;Eigen3::Eigen;NLopt::nlopt;pagmo::IPOPT::header"
)
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.5`
 - nixpkgs: `/nix/store/dymk00vawazrjcfvjnjw586jg7ijbngf-source`

### Notify maintainers

@gdinh  @costrouc @qbisi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480860
