From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc: use of `sanitiseHeaderPathsHook` hook causes rebuilds in `installPhase` for some derivations
Date: Sat, 26 Jul 2025 08:25:44 +0000
Message-ID: <428546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428546
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The introduction of `sanitiseHeaderPathsHook` in https://github.com/NixOS/nixpkgs/pull/418819 has been causing issues in [our project](https://github.com/huggingface/kernel-builder) which uses CMake/Ninja. For some reason it results in CMake + ninja/make thinking objects are not up-to-date anymore, causing them to be built again in the `installPhase`. Since we use our project to build kernels like flash-attention which can take 1-2 hours, with this change they take 2-4 hours.

I have found it quite hard to debug. Ninja logging does not give much information, but `make -debug=b` gives some strange output that eventually led me to this PR. The output is pretty long, so see the gist below. But it consists of lines like this for (seemingly) each C++ standard library header file:

```
   Must remake target '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm'.
   Successfully remade target file '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm'.
[...]
   Prerequisite '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-13.3.0/include/c++/13.3.0/algorithm' of target 'CMakeFiles/_relu_acf2ddc_dirty.dir/relu_cuda/relu.cu.o' does not exist.
```

Full make output: https://gist.github.com/danieldk/8b445776745bf44721f3de8c28b6cbaf

If I undo this patch: https://github.com/danieldk/nixpkgs/commit/b8c111896dfa8209c7ea98991b29932d680793e2 , the rebuilds in `installPhase` are gone.

See _Steps to reproduce_ for an example in nixpkgs.

My current theory is that some CMake script uses the C preprocessor to find the header dependencies of a file and this change trips it up, making it use the fake paths rather than the real header paths.

### Steps to reproduce

First example I found in nixpkgs:

```
$ nix-build -E "with import ./. { config = { cudaSupport = true; allowUnfree = true; }; }; magma-cuda-static"
[...]
Running phase: buildPhase
[...]
[347/3492] Building CUDA object CMakeFiles/magma.dir/magmablas/zgemv_conj.cu.o
[...]
buildPhase completed in 21 minutes 55 seconds
Running phase: installPhase
[...]
[1/1324] Building CUDA object CMakeFiles/magma.dir/magmablas/zgemv_conj.cu.o
[...]
installPhase completed in 22 minutes 44 seconds
```

Full log: https://gist.github.com/danieldk/97eceeb9568968b0af290c136d5b78e6

`nccl`, which is built as a dependency of magma also does not seem to be happy about it (though seems more harmless in the `nccl` case). Outputting a lot of:

```
Compiling       src/device/common.cu
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/memoryfwd.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/gthr-default.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/iosfwd: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/postypes.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/bits/stringfwd.h: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/cwchar: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/chrono: No such file or directory
realpath: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gcc-14.3.0/include/c++/14.3.0/iterator: No such file or directory
```

### Expected behaviour

Not rebuilding all objects again in `installPhase`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.1744f3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fqwc3ghi5qfdmzklpwssbamxcqj1vgl3-source`

### Notify maintainers

@emilazy @symphorien @synthetica @vcunat @Ericson2314 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428546
