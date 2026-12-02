From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: document `intel-media-driver-free` and its considerations
Date: Wed, 02 Dec 2026 20:50:40 +0000
Message-ID: <596800.patch.7db791c274a9@nixpkgs.nixlore.dev>
In-Reply-To: <596800@nixpkgs.nixlore.dev>
References: <596800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596800/commits/7db791c274a9ac088af0bd928445dc2b1b854cfe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0de1c21f454fdb556333ba1ba2cc49ae4cb84b2a)
---
 .../manual/configuration/gpu-accel.chapter.md  | 14 ++++++++++++++
 nixos/modules/hardware/graphics.nix            | 18 ++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
index 0046337320a5..2298494bcc90 100644
--- a/nixos/doc/manual/configuration/gpu-accel.chapter.md
+++ b/nixos/doc/manual/configuration/gpu-accel.chapter.md
@@ -146,6 +146,20 @@ Modern Intel GPUs use the iHD driver, which can be installed with:
 { hardware.graphics.extraPackages = [ intel-media-driver ]; }
 ```
 
+Note that this package includes nonfree render kernels by default. If you
+prefer, and you're willing to forgo any extra functionality provided by these
+render kernels for your hardware, you can install the version with only free
+software render kernels. Consult [the upstream
+README](https://github.com/intel/media-driver#components-and-features) for
+more information on which feature/hardware combinations require unfree render
+kernels.
+
+The free version of the iHD driver can be installed with:
+
+```nix
+{ hardware.graphics.extraPackages = [ intel-media-driver-free ]; }
+```
+
 Older Intel GPUs use the i965 driver, which can be installed with:
 
 ```nix
diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
index 627cf19333bf..29437db0aff1 100644
--- a/nixos/modules/hardware/graphics.nix
+++ b/nixos/modules/hardware/graphics.nix
@@ -97,6 +97,15 @@ in
         ::: {.note}
         intel-media-driver supports hardware Broadwell (2014) or newer. Older hardware should use the mostly unmaintained intel-vaapi-driver driver.
         :::
+        ::: {.note}
+        intel-media-driver includes nonfree render kernels by default. If you
+        prefer, and you're willing to forgo any extra functionality provided by these
+        render kernels for your hardware, you can install the version with only free
+        software render kernels, intel-media-driver-free. Consult [the upstream
+        README](https://github.com/intel/media-driver#components-and-features) for
+        more information on which feature/hardware combinations require unfree render
+        kernels.
+        :::
       '';
       type = lib.types.listOf lib.types.package;
       default = [ ];
@@ -111,6 +120,15 @@ in
         ::: {.note}
         intel-media-driver supports hardware Broadwell (2014) or newer. Older hardware should use the mostly unmaintained intel-vaapi-driver driver.
         :::
+        ::: {.note}
+        intel-media-driver includes nonfree render kernels by default. If you
+        prefer, and you're willing to forgo any extra functionality provided by these
+        render kernels for your hardware, you can install the version with only free
+        software render kernels, intel-media-driver-free. Consult [the upstream
+        README](https://github.com/intel/media-driver#components-and-features) for
+        more information on which feature/hardware combinations require unfree render
+        kernels.
+        :::
       '';
       type = lib.types.listOf lib.types.package;
       default = [ ];
