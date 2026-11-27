From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable R8169_LEDS
Date: Fri, 27 Nov 2026 19:36:42 +0000
Message-ID: <594318.patch.40b29ef36063@nixpkgs.nixlore.dev>
In-Reply-To: <594318@nixpkgs.nixlore.dev>
References: <594318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594318/commits/40b29ef3606362ee3df247131ed4177f0d3c144b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This boolean exists so the driver can be built when LED support is
completely enabled.  Fedora also enables it.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3d7e5a2159e6..b6d7dc8095bd 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -410,6 +410,8 @@ let
 
       # Gate for the DINGHAI_PF module
       DINGHAI = whenAtLeast "7.3" yes;
+
+      R8169_LEDS = whenAtLeast "6.8" yes;
     }
     // lib.optionalAttrs (stdenv.hostPlatform.system == "aarch64-linux") {
       # Not enabled by default, hides modules behind it
