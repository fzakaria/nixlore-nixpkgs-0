From: "leonardohn" <leonardohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blas, lapack: Unsupported CUDA and ROCm providers
Date: Sat, 13 Sep 2025 00:36:30 +0000
Message-ID: <442509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442509
X-GitHub-Login: leonardohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `blas` and `lapack` are supposed to be generic wrappers around BLAS and LAPACK providers, however, in their current state they are incompatible with CUDA and ROCm providers. The reason is that an attribute named `blas64` is added to the derivation arguments, being unable to use the following packages as providers:

- `cudaPackages.libcublas`
- `cudaPackages.cuda_cudart`
- `rocmPackages.rocblas`
- `rocmPackages.rocsolver`

I tried to implement a wrapper to ignore that extra attribute, with no success. Are there other solutions to fix this without reimplementing `blas` and `lapack`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442509
