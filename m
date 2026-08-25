From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: fix build for -none-elf targets
Date: Tue, 25 Aug 2026 16:36:03 +0000
Message-ID: <556454.patch.ff13100ada93@nixpkgs.nixlore.dev>
In-Reply-To: <556454@nixpkgs.nixlore.dev>
References: <556454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556454/commits/ff13100ada938dcaf76abe4c00da4bb607c04112
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like changes to default hardening flags on riscv64 and loongarch64
broke build for *-none-elf. Let's apply the fix for aarch64-none-elf to
these targets too.
---
 pkgs/applications/virtualization/OVMF/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index a34d78bdcfbd..73ba92fed236 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -213,7 +213,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     "pic"
     "fortify"
   ]
-  ++ lib.optional stdenv.hostPlatform.isAarch64 "relro";
+  ++ lib.optional stdenv.hostPlatform.isNone "relro";
 
   buildFlags =
     # IPv6 has no reason to be disabled.
