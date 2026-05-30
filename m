From: "jadeezomg" <jadeezomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 30 May 2026 11:38:05 +0000
Message-ID: <507754.c4582712178@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4582712178
X-GitHub-Login: jadeezomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyo, hope this is everything you need: 
[handy-build.log.gz](https://github.com/user-attachments/files/28420655/handy-build.log.gz)


- **Commit:** `10d9c5372a0a29b50ff19d9776af4ee93795c6ec`
- **Platform:** `x86_64-linux`
- **Result:** fails at link (isolated build, no flake overrides)

## Error

`ggml-vulkan.cpp` in `libwhisper_rs_sys-*.rlib`: undefined references to `matmul_id_subgroup_*_cm1_*` shader symbols (~190 unique). Also 6 non-cm1: `mxfp4_f32_*`, `iq4_nl_f32_aligned_f16acc_*`.

```
undefined reference to `matmul_id_subgroup_mxfp4_f32_aligned_cm1_data'
undefined reference to `matmul_id_subgroup_iq4_nl_f32_aligned_f16acc_data'
collect2: error: ld returned 1 exit status
```

## Log attached

```bash
nix log /nix/store/y7knr9gbg311xly3hd57bifyg0bb4890-handy-0.8.3.drv
```

## Machine

- **CPU:** AMD Ryzen 9 9950X3D (16c/32t)
- **RAM:** 64 GiB
- **GPU:** NVIDIA RTX 5080

No OOM/`Killed` in log.

## Toolchain (same as maintainer report)

shaderc 2026.1 · gcc 15.2.0 · cmake 4.1.2 · vulkan-headers 1.4.341.0 · whisper-rs-sys 0.15.0
