From: "andreyplus" <andreyplus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glew: patch breaks CMake build
Date: Wed, 23 Jul 2025 09:06:37 +0000
Message-ID: <427693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427693
X-GitHub-Login: andreyplus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When assembling using the [patch](https://github.com/NixOS/nixpkgs/pull/218352), the assembly breaks.

### Steps to reproduce
```sh
$ cat CMakeLists.txt                                                                                                                                                                                          
cmake_minimum_required(VERSION 3.11)
project(Project)
add_executable(Project main.cpp)
find_package(GLEW REQUIRED)
target_link_libraries(Project PRIVATE GLEW::GLEW)

$ cat main.cpp
int main() {}

$ cat shell.nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
        packages = with pkgs; [
                cmake
                glew
        ];
}

$cat shell_fix.nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
        packages = with pkgs; [
                cmake
                ninja
                (glew.overrideAttrs (finalAttrs: prevAttrs: {
                        postInstall = ''
moveToOutput lib/cmake "''${!outputDev}"
moveToOutput lib/pkgconfig "''${!outputDev}"

cat >> "''${!outputDev}"/lib/cmake/glew/glew-config.cmake <<EOF
            # nixpkg's workaround for a cmake bug
            # https://discourse.cmake.org/t/the-findglew-cmake-module-does-not-set-glew-libraries-in-some-cases/989/3
            set(GLEW_VERSION "$version")
            set(GLEW_LIBRARIES GLEW::glew\''${_glew_target_postfix})
            get_target_property(GLEW_INCLUDE_DIRS GLEW::glew\''${_glew_target_postfix} INTERFACE_INCLUDE_DIRECTORIES)
            EOF
            ''; }))
        ];
}

$ nix-shell shell.nix --run "mkdir build && (cd build && cmake -DCMAKE_BUILD_TYPE=Debug .. && cmake --build .)"
...
make[2]: *** No rule to make target 'GLEW', needed by 'Project'.  Stop.
...

$ nix-shell shell_fix.nix --run "mkdir build && (cd build && cmake -DCMAKE_BUILD_TYPE=Debug .. && cmake --build .)"
...
[100%] Built target Project
```
### Expected behaviour

The project must be assembled without a fix

### Screenshots

_No response_

### Relevant log output
```console
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/a0d7m3zn9p2dfa1h7ag9h2wzzr2w25sn-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/a0d7m3zn9p2dfa1h7ag9h2wzzr2w25sn-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found GLEW: /nix/store/sijv03md3y5v8prmg8xk3fm0p886ajld-glew-2.2.0-dev/lib/cmake/glew/glew-config.cmake
-- Configuring done (0.4s)
-- Generating done (0.0s)
-- Build files have been written to: /tmp/tmp.sokaa4dlxK/build
[ 50%] Building CXX object CMakeFiles/Project.dir/main.cpp.o
make[2]: *** No rule to make target 'GLEW', needed by 'Project'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:87:
```
### Additional context

File build/CMakeFiles/Project.dir/build.make

1.  Without fix:
```
...
Project: CMakeFiles/Project.dir/compiler_depend.ts
Project: GLEW
Project: /nix/store/7227amwg7k4sbl6mhglq17v5x5ki54ks-libglvnd-1.7.0/lib/libGL.so
...
```
2. With fix:
```
...
Project: CMakeFiles/Project.dir/compiler_depend.ts
Project: /nix/store/rcmkghka38q7zwqljz5xcagvh040l5c3-glew-2.2.0/lib/libGLEW.so.2.2.0
Project: /nix/store/7227amwg7k4sbl6mhglq17v5x5ki54ks-libglvnd-1.7.0/lib/libGL.so
...
```
### System metadata
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250718.f01fe91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4878dzkl1bdxv6wqavzy7bdracvl9q16-source`
```
### Notify maintainers

@Mic92

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427693
