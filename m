From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cuda_nvcc: also patch math_functions.hpp for glibc 2.42
Date: Wed, 11 Mar 2026 00:25:17 +0000
Message-ID: <498678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498678
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The existing glibc 2.42 compatibility patch ([added in #484031](https://github.com/NixOS/nixpkgs/pull/484031)) fixes function signatures in `math_functions.h` but misses `math_functions.hpp`, which has the same `rsqrt`/`sinpi`/`cospi` functions wrapped in `__func__()` macros. Without `throw()` annotations on these, C++ compilation against CUDA headers fails when glibc 2.42 declares the same functions with `throw()`.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498678
base-commit: 3b5e6b496e707ba56eac4b9e7dd66daafcbcb823
