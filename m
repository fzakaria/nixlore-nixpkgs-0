From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: CMake project using CUDA always rebuilds all targets
Date: Sun, 10 Aug 2025 22:31:47 +0000
Message-ID: <432646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432646
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Targets using the CUDA language are always rebuilt in CMake projects.

### Steps to reproduce

Enter this nix shell:
```nix
{
  pkgs ? import <nixpkgs> { config.allowUnfree = true; },
}:

pkgs.mkShell {

  nativeBuildInputs =
    with pkgs; [ cmake ninja gcc cudaPackages.cuda_nvcc cudaPackages.cuda_cudart];
}
```
Initialize the reproducer directory with these two files:
```C++
// main.cu
int main() { return 0; }
```
```CMake
// CMakeLists.txt
cmake_minimum_required(VERSION 3.18)
project(hello_cuda LANGUAGES CXX CUDA)
set(CMAKE_CUDA_ARCHITECTURES 75)
add_executable(hello_cuda main.cu)
```
Create a build directory, configure, and repeatedly build the project:
```
mkdir build
cd build
cmake ..
cmake --build .
cmake --build .
```
The second time you build, it will rebuild the "hello_cuda" target even thought absolutely nothing has changed. I tried my best to find the solution but I need help 🙏

Running `make -d hello_cuda | grep eeeeee`, one can see that some targets use some "poisoned" file paths to files that don't exists, which is why they are always re-generated:
```txt
   Considering target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
    File '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit' does not exist.
    Looking for an implicit rule for '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
    No implicit rule found for '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
   Finished prerequisites of target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
   Must remake target '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
   Successfully remade target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bit'.
   Considering target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/concept_check.h'.
    File '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/concept_check.h' does not exist.
    Looking for an implicit rule for '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/concept_check.h'.
    No implicit rule found for '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/concept_check.h'.
```
This seems to be related to this hack to avoid storing paths in `gcc`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/common/builder.nix#L210

I guess the gcc hack is incomplete, or something needs to be adapted also elsewhere.

Unfortunately, without this being fixed, NixOS is unfortunately not viable to develop large CUDA projects.

### Expected behaviour

Target should not be rebuilt when building the second time after no changes.

### Screenshots

https://github.com/user-attachments/assets/af7b834f-53fa-4fe6-8bbc-b6091e2f99bd

### Relevant log output
```console
See above.
```
### Additional context

None.

### System metadata
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11pre840654.c2ae88e026f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/adimvwhbppan4sq5kyrk14ysrbskb8b9-nixos/nixos`
```
### Notify maintainers

@ConnorBaker @prusnak @samuela @SomeoneSerge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432646
