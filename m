From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: don't set default nvcc arch flags
Date: Mon, 29 Jun 2026 17:50:13 +0000
Message-ID: <536525.c4835433546@nixpkgs.nixlore.dev>
In-Reply-To: <536525@nixpkgs.nixlore.dev>
References: <536525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536525#issuecomment-4835433546
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when setting CUDA_ARCH_LIST:

```
CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
  Unknown CUDA Architecture Name 10.0 in CUDA_SELECT_NVCC_ARCH_FLAGS
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:249 (message):
  arch_bin wasn't set for some reason
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
  Unknown CUDA Architecture Name 10.3 in CUDA_SELECT_NVCC_ARCH_FLAGS
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:249 (message):
  arch_bin wasn't set for some reason
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
  Unknown CUDA Architecture Name 12.0 in CUDA_SELECT_NVCC_ARCH_FLAGS
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:249 (message):
  arch_bin wasn't set for some reason
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:245 (message):
  Unknown CUDA Architecture Name 12.1 in CUDA_SELECT_NVCC_ARCH_FLAGS
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)


CMake Error at /nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/share/cmake-4.1/Modules/FindCUDA/select_compute_arch.cmake:249 (message):
  arch_bin wasn't set for some reason
Call Stack (most recent call first):
  CMakeLists.txt:541 (cuda_select_nvcc_arch_flags)
```

It looks like FindCUDA doesn't even accept double digit major version numbers based on the [regex here](https://github.com/Kitware/CMake/blob/4933a2de10fa5953ca0593eeef6f26a5a53287f7/Modules/FindCUDA/select_compute_arch.cmake#L213). I assume they just arent putting in any additional effort to FindCUDA given that it's deprecated.
