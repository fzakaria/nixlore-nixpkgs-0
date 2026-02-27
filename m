From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heaptrack
Date: Fri, 27 Feb 2026 16:12:53 +0000
Message-ID: <494857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494857
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try building heaptrack on `2fc6539b481e1d2569f25f8799236694180c0993` or later (not sure if that's the first commit

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
heaptrack> -- Performing Test HAVE_LINUX_HEADERS - Success
heaptrack> CMake Deprecation Warning at 3rdparty/robin-map/CMakeLists.txt:1 (cmake_minimum_required):
heaptrack>   Compatibility with CMake < 3.10 will be removed from a future version of
heaptrack>   CMake.
heaptrack> 
heaptrack>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
heaptrack>   to tell CMake that the project requires at least <min> but has been updated
heaptrack>   to work with policies introduced by <max> or earlier.
heaptrack> 
heaptrack> 
heaptrack> -- Found Elfutils: /nix/store/ly75dwffvk8arjl4l1asi9zhf10nmlqj-elfutils-0.194/lib/libdw.so (Required is at least version "0.158")
heaptrack> CMake Warning (dev) at src/interpret/CMakeLists.txt:6 (find_package):
heaptrack>   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
heaptrack>   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
heaptrack>   set the policy and suppress this warning.
heaptrack> 
heaptrack> This warning is for project developers.  Use -Wno-dev to suppress it.
heaptrack> 
fex> [206/389] Building C object External/jemalloc_glibc/CMakeFiles/FEX_jemalloc_glibc.dir/src/test_hooks.c.o
heaptrack> -- Found Boost: /nix/store/a1wis5hpvics9crgjk7d3j4jfmwx46vs-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version "1.89.0", minimum required is "1.41.0") found components: program_options
heaptrack> -- Could NOT find LibRustcDemangle (missing: LIBRUSTC_DEMANGLE_LIBRARIES) 
fex> [207/389] Building C object External/jemalloc_glibc/CMakeFiles/FEX_jemalloc_glibc.dir/src/sz.c.o
heaptrack> -- Could NOT find LibDDemangle (missing: LIBD_DEMANGLE_LIBRARIES) 
heaptrack> CMake Warning (dev) at src/analyze/CMakeLists.txt:5 (find_package):
heaptrack>   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
heaptrack>   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
heaptrack>   set the policy and suppress this warning.
heaptrack> 
heaptrack> This warning is for project developers.  Use -Wno-dev to suppress it.
heaptrack> 
heaptrack> CMake Error at /nix/store/a1wis5hpvics9crgjk7d3j4jfmwx46vs-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
heaptrack>   Could not find a package configuration file provided by "boost_system"
heaptrack>   (requested version 1.89.0) with any of the following names:
heaptrack> 
heaptrack>     boost_systemConfig.cmake
heaptrack>     boost_system-config.cmake
heaptrack> 
heaptrack>   Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
heaptrack>   "boost_system_DIR" to a directory containing one of the above files.  If
heaptrack>   "boost_system" provides a separate development package or SDK, be sure it
heaptrack>   has been installed.
heaptrack> Call Stack (most recent call first):
heaptrack>   /nix/store/a1wis5hpvics9crgjk7d3j4jfmwx46vs-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
heaptrack>   /nix/store/jzkw4x0b77fv2il53vpp6fylc09a6p75-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
heaptrack>   src/analyze/CMakeLists.txt:5 (find_package)
heaptrack> 
heaptrack> 
heaptrack> -- Configuring incomplete, errors occurred!
```
### Additional context

most likely related to https://github.com/NixOS/nixpkgs/issues/485826

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260210.8ee95bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.2`
 - nixpkgs: `/nix/store/s6rajlfs8qm9hi0xl9h1m3x9qjkb49sd-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494857
