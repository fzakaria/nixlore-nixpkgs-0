From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-container-toolkit: disable create-symlinks hook
Date: Sat, 15 Nov 2025 15:16:54 +0000
Message-ID: <461949.patch.b03f1d82c851@nixpkgs.nixlore.dev>
In-Reply-To: <461949@nixpkgs.nixlore.dev>
References: <461949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461949/commits/b03f1d82c851cc23c3c087dcbae2de42c8f1b27a
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the problem of not being able to run containers mounting
the `/nix` directory within the container (used extensively for
example by tools like `distrobox`)
---
 .../services/hardware/nvidia-container-toolkit/cdi-generate.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
index 33a47013bab4..f959e78a335d 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
@@ -37,6 +37,7 @@ writeScriptBin "nvidia-cdi-generator" ''
       }
       --discovery-mode ${discovery-mode} \
       --device-name-strategy ${device-name-strategy} \
+      --disable-hook create-symlinks \
       --ldconfig-path ${lib.getExe' glibc "ldconfig"} \
       --library-search-path ${lib.getLib nvidia-driver}/lib \
       --nvidia-cdi-hook-path ${lib.getOutput "tools" nvidia-container-toolkit}/bin/nvidia-cdi-hook \
