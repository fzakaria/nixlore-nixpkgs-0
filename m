From: "Cole" <65095161+zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia-container-toolkit: find the driver's graphics configs
Date: Wed, 08 Jul 2026 14:44:28 +0000
Message-ID: <539636.patch.b0510dca7c08@nixpkgs.nixlore.dev>
In-Reply-To: <539636@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636/commits/b0510dca7c080f2c10d15360229808432904e5a5
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-ctk only looks in /etc and /usr/share for the EGL vendor and Vulkan ICD files, so on NixOS it never mounted them into containers. Point it at the driver's share directory. /etc stays in the list because the flag replaces the defaults.
---
 .../services/hardware/nvidia-container-toolkit/cdi-generate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
index 2938ee0802c2..2ab80160f2b0 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
@@ -44,6 +44,8 @@ writeScriptBin "nvidia-cdi-generator" ''
       ${lib.concatMapStringsSep " \\\n" (hook: "--enable-hook ${hook}") enable-hooks} \
       --ldconfig-path ${lib.getExe' glibc "ldconfig"} \
       --library-search-path ${lib.getLib nvidia-driver}/lib \
+      --config-search-path /etc \
+      --config-search-path ${lib.getLib nvidia-driver}/share \
       --nvidia-cdi-hook-path ${lib.getOutput "tools" nvidia-container-toolkit}/bin/nvidia-cdi-hook \
       ${lib.escapeShellArgs extraArgs}
   }
