From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] low_latency_layer: init at 0.2.0
Date: Sat, 23 May 2026 22:35:08 +0000
Message-ID: <523475.patch.b9ae31ea0e14@nixpkgs.nixlore.dev>
In-Reply-To: <523475@nixpkgs.nixlore.dev>
References: <523475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523475/commits/b9ae31ea0e1485c19ce6e1aaf9a57ca07521c480
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/low_latency_layer/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/lo/low_latency_layer/package.nix

diff --git a/pkgs/by-name/lo/low_latency_layer/package.nix b/pkgs/by-name/lo/low_latency_layer/package.nix
new file mode 100644
index 000000000000..122f8136fad7
--- /dev/null
+++ b/pkgs/by-name/lo/low_latency_layer/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-utility-libraries,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "low_latency_layer";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Korthos-Software";
+    repo = "low_latency_layer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mnGAH0m19wOkWEowpcPRHXQSc6HGYW+CFYxjPF2onk4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    vulkan-headers
+    vulkan-loader
+    vulkan-utility-libraries
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "A Vulkan layer that reduces latency by implementing both AMD and NVIDIA's latency reduction technologies.";
+    longDescription = ''
+      A C++23 implicit Vulkan layer that reduces click-to-photon latency by implementing both AMD and NVIDIA's latency reduction technologies.
+      By providing hardware-agnostic implementations of the VK_NV_low_latency2 and VK_AMD_anti_lag device extensions, this layer brings Reflex and Anti-Lag capabilities to AMD and Intel GPUs. When paired with dxvk-nvapi to forward the relevant calls, it bypasses the need for official driver-level support.
+      The layer also eliminates a hardware support disparity as considerably more applications support NVIDIA's Reflex than AMD's Anti-Lag.
+      To use this in NixOS add this package to hardware.graphics.extraPackages.
+    '';
+    homepage = "https://github.com/Korthos-Software/low_latency_layer";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      returntoreality
+    ];
+  };
+})
