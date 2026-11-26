From: "dawg" <code@dawg.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tang: fix race condition with dynamic run directory
Date: Thu, 26 Nov 2026 09:15:24 +0000
Message-ID: <593508.patch.fb15db07bd18@nixpkgs.nixlore.dev>
In-Reply-To: <593508@nixpkgs.nixlore.dev>
References: <593508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593508/commits/fb15db07bd18d9d8fe4fef1358e73bcf275e1f74
X-GitHub-Login: MartinNowak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- independent socket activations each create and delete the same runtime directory (no RuntimeDirectoryPreserve) and can race `Failed to set up mount namespacing: /run/tang: No such file or directory`
- fixed by removing unused RuntimeDirectory
- similar [sshd bug in ubuntu](https://lists.ubuntu.com/archives/foundations-bugs/2021-July/458037.html)
---
 nixos/modules/services/security/tang.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
index 5efb05fd324b..eed851b0f514 100644
--- a/nixos/modules/services/security/tang.nix
+++ b/nixos/modules/services/security/tang.nix
@@ -49,7 +49,6 @@ in
         StandardError = "journal";
         DynamicUser = true;
         StateDirectory = "tang";
-        RuntimeDirectory = "tang";
         StateDirectoryMode = "700";
         UMask = "0077";
         CapabilityBoundingSet = [ "" ];
