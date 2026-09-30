From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] nvidia_x11: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:44 +0000
Message-ID: <568700.patch.4560fe3e847e@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/4560fe3e847e91da84a3caa25de083f1614a2952
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index e6c1595ae572..06e9214a892f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -333,5 +333,12 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
     broken = broken && brokenOpen;
+    identifiers.cpeParts = {
+      vendor = "nvidia";
+      product = "gpu_display_driver";
+      inherit version;
+      target_sw = "linux";
+      update = "*";
+    };
   };
 })
