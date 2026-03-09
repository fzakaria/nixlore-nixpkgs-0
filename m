From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/container-config: disable boot.kexec
Date: Mon, 09 Mar 2026 10:58:06 +0000
Message-ID: <498188.patch.274799e69c6a@nixpkgs.nixlore.dev>
In-Reply-To: <498188@nixpkgs.nixlore.dev>
References: <498188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498188/commits/274799e69c6a45200bdab1b6a473e7099584c17f
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Containers don't have their own kernel so including kexec doesn't make sense.
---
 nixos/modules/virtualisation/container-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/container-config.nix b/nixos/modules/virtualisation/container-config.nix
index 275ae2ec78ac..2351d3993ab2 100644
--- a/nixos/modules/virtualisation/container-config.nix
+++ b/nixos/modules/virtualisation/container-config.nix
@@ -16,6 +16,7 @@ with lib;
     # containers don't have a kernel
     boot.kernel.enable = false;
     boot.modprobeConfig.enable = false;
+    boot.kexec.enable = false;
 
     console.enable = mkDefault false;
 
