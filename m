From: "Adam Clark" <clark.adam.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] NixOS/oci-containers: deduplicate network list
Date: Thu, 24 Jul 2025 06:46:42 +0000
Message-ID: <427978.patch.b520fa7af3dd@nixpkgs.nixlore.dev>
In-Reply-To: <427978@nixpkgs.nixlore.dev>
References: <427978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427978/commits/b520fa7af3ddc2b75fec9d000b4b2d8217eea51f
X-GitHub-Login: clarkadamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 0cd9acd9a042..7e88009d4c2d 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -512,7 +512,7 @@ let
           filterAttrs (_: v: v == false) container.capabilities
         )
         ++ map (d: "--device=${escapeShellArg d}") container.devices
-        ++ map (n: "--network=${escapeShellArg n}") container.networks
+        ++ map (n: "--network=${escapeShellArg n}") (lib.lists.unique container.networks)
         ++ [ "--pull ${escapeShellArg container.pull}" ]
         ++ map escapeShellArg container.extraOptions
         ++ [ container.image ]
