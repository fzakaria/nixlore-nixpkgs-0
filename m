From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages.rocblas: bench and test data in $out/bin
Date: Tue, 21 Oct 2025 03:13:57 +0000
Message-ID: <454079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454079
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

rocblas is including ~1.1G of test/bench related files in the default output, even for single ISA builds.

```
total 1.1G
-r--r--r-- 1 nobody nogroup 1.9K Dec 31  1969 rocblas_clients_readme.txt
-r-xr-xr-x 1 nobody nogroup  12K Dec 31  1969 rocblas-example-c-dgeam
-r-xr-xr-x 1 nobody nogroup  13K Dec 31  1969 rocblas-example-hip-complex-her2
-r-xr-xr-x 1 nobody nogroup  18K Dec 31  1969 rocblas-example-fortran-axpy
-r-xr-xr-x 1 nobody nogroup  18K Dec 31  1969 rocblas-example-fortran-gemv
-r-xr-xr-x 1 nobody nogroup  18K Dec 31  1969 rocblas-example-fortran-scal
-r--r--r-- 1 nobody nogroup  22K Dec 31  1969 rocblas_extras.yaml
-r--r--r-- 1 nobody nogroup  23K Dec 31  1969 rocblas_common.yaml
-r--r--r-- 1 nobody nogroup  25K Dec 31  1969 rocblas_smoke.yaml
-r-xr-xr-x 1 nobody nogroup  25K Dec 31  1969 rocblas-example-gemv-graph-capture
-r-xr-xr-x 1 nobody nogroup  26K Dec 31  1969 rocblas_gentest.py
-r--r--r-- 1 nobody nogroup  38K Dec 31  1969 rocblas_template.yaml
-r-xr-xr-x 1 nobody nogroup  59K Dec 31  1969 rocblas-example-scal-template
-r-xr-xr-x 1 nobody nogroup  59K Dec 31  1969 rocblas-example-sscal
-r-xr-xr-x 1 nobody nogroup  63K Dec 31  1969 rocblas-example-sgemm
-r-xr-xr-x 1 nobody nogroup  63K Dec 31  1969 rocblas-example-solver
-r-xr-xr-x 1 nobody nogroup  69K Dec 31  1969 rocblas-example-user-driven-tuning
-r-xr-xr-x 1 nobody nogroup  74K Dec 31  1969 rocblas-example-scal-multiple-strided-batch
-r-xr-xr-x 1 nobody nogroup  78K Dec 31  1969 rocblas-example-sgemm-strided-batched
-r-xr-xr-x 1 nobody nogroup  83K Dec 31  1969 rocblas-example-sgemm-multiple-strided-batch
-r--r--r-- 1 nobody nogroup 288K Dec 31  1969 rocblas_general.yaml
-r-xr-xr-x 1 nobody nogroup  72M Dec 31  1969 rocblas-bench
-r-xr-xr-x 1 nobody nogroup  72M Dec 31  1969 rocblas-gemm-tune
-r-xr-xr-x 1 nobody nogroup  80M Dec 31  1969 rocblas-test
-r--r--r-- 1 nobody nogroup 890M Dec 31  1969 rocblas_gtest.data
```

### Steps to reproduce

nix build .#rocmPackages.rocblas

Look in result/bin

### Expected behaviour

Test/bench data shouldn't be in the "out" output

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, loongarch64-linux, riscv64-linux
Features: gc, signed-caches
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/72nix4n4msrg8lvbwlvb1zj0pp63mysz-lix-2.94.0-pre-20251018_6e2edbff930d/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

cc @NixOS/rocm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454079
