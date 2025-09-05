From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages: add gfx1151 to gpuTargets
Date: Fri, 05 Sep 2025 15:16:42 +0000
Message-ID: <440359.c3258733756@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359#issuecomment-3258733756
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you been able to test this works for any particular usecase?

Requires further work or this'll cause some packages to fail.

```
composable_kernel-_mha> In file included from /build/source/build/library/src/tensor_operation_instance/gpu/mha/fmha_fwd.hpp:6:
composable_kernel-_mha> In file included from /build/source/include/ck_tile/core.hpp:10:
composable_kernel-_mha> /build/source/include/ck_tile/core/arch/amd_buffer_addressing.hpp:28:36: error: use of undeclared identifier 'CK_TILE_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-_mha>    28 |     buffer_resource res{ptr, size, CK_TILE_BUFFER_RESOURCE_3RD_DWORD};
composable_kernel-_mha>       |                                    ^
rocsparse> Job completed: /build/rocsparse_csrsv_solve-gfx906-a7f202.o
composable_kernel-_mha> In file included from /build/source/build/library/src/tensor_operation_instance/gpu/mha/fmha_fwd_d32_fp16_batch_shb_b128x64x16x32x32x32_r2x1x1_r2x1x1_w32x32x16_w32x32x16_qr_async_vr_psddv_mask_lse_dropout.cpp:5:
composable_kernel-_mha> In file included from /build/source/build/library/src/tensor_operation_instance/gpu/mha/fmha_fwd.hpp:6:
composable_kernel-_mha> In file included from /build/source/include/ck_tile/core.hpp:10:
composable_kernel-_mha> /build/source/include/ck_tile/core/arch/amd_buffer_addressing.hpp:28:36: error: use of undeclared identifier 'CK_TILE_BUFFER_RESOURCE_3RD_DWORD'
composable_kernel-_mha>    28 |     buffer_resource res{ptr, size, CK_TILE_BUFFER_RESOURCE_3RD_DWORD};
composable_kernel-_mha>       |                                    ^
```
