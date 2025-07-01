From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libtensorflow
Date: Tue, 01 Jul 2025 21:26:51 +0000
Message-ID: <421617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421617
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1. Build `libtensorflow` on `x86_64-linux`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298612172

### Relevant log output

```console
ERROR: /build/source/tensorflow/python/lib/core/BUILD:272:11: Compiling tensorflow/python/lib/core/ndarray_tensor.cc failed: (Exit 1): gcc failed: error executing command /nix/store/d0gyvazpdi34ylzh0v8qnbpbrhki8jgx-gcc-wrapper-12>
tensorflow/python/lib/core/ndarray_tensor.cc: In function 'const char* tensorflow::{anonymous}::numpy_type_name(int)':
tensorflow/python/lib/core/ndarray_tensor.cc:70:15: error: 'NPY_NTYPES' was not declared in this scope; did you mean 'NPY_TYPES'?
   70 |     TYPE_CASE(NPY_NTYPES);
      |               ^~~~~~~~~~
tensorflow/python/lib/core/ndarray_tensor.cc:43:8: note: in definition of macro 'TYPE_CASE'
   43 |   case s:            \
      |        ^
tensorflow/python/lib/core/ndarray_tensor.cc: In function 'tsl::Status tensorflow::{anonymous}::PyArrayDescr_to_TF_DataType(PyArray_Descr*, TF_DataType*)':
tensorflow/python/lib/core/ndarray_tensor.cc:87:14: error: 'PyArray_Descr' has no member named 'fields'
   87 |   if (descr->fields == nullptr) {
      |              ^~~~~~
tensorflow/python/lib/core/ndarray_tensor.cc:91:26: error: 'PyArray_Descr' has no member named 'fields'
   91 |   if (PyDict_Next(descr->fields, &pos, &key, &value)) {
      |                          ^~~~~~
INFO: Elapsed time: 2240.881s, Critical Path: 298.51s
INFO: 9417 processes: 1032 internal, 8385 local.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
```

### Additional context

_No response_

### System metadata

Nixpkgs 7284e2decc982b81a296ab35aa46e804baaa1cfe

### Notify maintainers

@abbradar as maintainer, @NixOS/cuda-maintainers as General CUDA Touchers as maintainer seems to be inactive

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421617
