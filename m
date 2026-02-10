From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Tue, 10 Feb 2026 14:08:26 +0000
Message-ID: <489098.patch.43262f124473@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098/commits/43262f1244738533ed02c0b5fca491bfd6254e10
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport two patches from rocm-systems for gfx1151 (Strix Halo):

hsakmt: bump vgpr count for gfx1151
  We apply only the change that adds a GFX_VERSION_GFX1151 define but
  not the default vgpr change which causes crashes on old kernels.
  The vgpr change was later partially reverted upstream.

hsakmt: Expose and use CWSR and Control stack sizes
  Fixes potential mismatches between stack sizes configured in the
  amdgpu kernel module and userspace by relying on kernel value when
  available. Falls back to hardcoded size based on ISA if kernel is
  too old. For gfx1151, also prints a warning that KFD ABI 1.20+ is
  recommended. This allows new kernels to work with this runtime
  detection mechanism. Only gfx1151 warns loudly because only it has
  had the size updated in kernel.

Hoping to resolve MES hang errors on gfx1151.
---
 .../rocm-modules/rocm-runtime/default.nix     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/rocm-modules/rocm-runtime/default.nix b/pkgs/development/rocm-modules/rocm-runtime/default.nix
index 5e82f2550cb7..ed10cc0f993d 100644
--- a/pkgs/development/rocm-modules/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/rocm-runtime/default.nix
@@ -67,6 +67,30 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ROCm/ROCR-Runtime/commit/41bfc66aef437a5b349f71105fa4b907cc7e17d5.patch";
       hash = "sha256-A7VhPR3eSsmjq2cTBSjBIz9i//WiNjoXm0EsRKtF+ns=";
     })
+    (fetchpatch {
+      # [PATCH] hsakmt: bump vgpr count for gfx1151 (#1807) (#1986)
+      # We apply only the change that adds a GFX_VERSION_GFX1151 define but
+      # *not* the default vgpr change which causes crashes on old kernels
+      # This was later partially reverted in # [PATCH] Revert "hsakmt: bump vgpr count for gfx1151 (#1807) (#1986)"
+      name = "rocr-runtime-gfx1151-vgpr.patch";
+      url = "https://github.com/ROCm/rocm-systems/commit/09ba45b3f43ec333a84a0ca178fcd1e3ea9400a9.patch";
+      relative = "projects/rocr-runtime";
+      includes = [ "libhsakmt/src/libhsakmt.h" ];
+      hash = "sha256-/V5i+sr88n7fK4yNjR/FpY0ZpiEG5xAD6Oq+9ZOikd4=";
+    })
+    (fetchpatch {
+      # [PATCH] hsakmt: Expose and use CWSR and Control stack sizes (#2200)
+      # Fixes potential mismatches between stack sizes configured in amdgpu kernel module
+      # and userspace by relying on kernel value when available
+      # Falls back to hardcoded size based on ISA if kernel is too old. For gfx1151, also prints:
+      # WARNING: KFD ABI 1.20+ is recommended … This may result in faults, crashes and other application instability
+      # This allows new kernels to work with this runtime detection mechanism
+      # Only gfx1151 warns loudly because only it has had the size updated in kernel…
+      name = "rocr-runtime-kernel-stack-size.patch";
+      url = "https://github.com/ROCm/rocm-systems/commit/7037a71f311c021974fafd13727dfefd8a1cc79d.patch";
+      relative = "projects/rocr-runtime";
+      hash = "sha256-EbDxuEvNu0fyQJZmqq0fbcCdNtaEWUbmyPLvcfqDPjc=";
+    })
     # This causes a circular dependency, aqlprofile relies on hsa-runtime64
     # which is part of rocm-runtime
     # Worked around by having rocprofiler load aqlprofile directly
