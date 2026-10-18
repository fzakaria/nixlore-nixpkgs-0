From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.doas: fix build
Date: Sun, 18 Oct 2026 17:11:48 +0000
Message-ID: <575669.patch.6df94fcdfada@nixpkgs.nixlore.dev>
In-Reply-To: <575669@nixpkgs.nixlore.dev>
References: <575669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575669/commits/6df94fcdfada70ca24ad2ee26bcea0d231739584
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas/package.nix b/pkgs/by-name/do/doas/package.nix
index 7f92bc33593d..cc882bee23e0 100644
--- a/pkgs/by-name/do/doas/package.nix
+++ b/pkgs/by-name/do/doas/package.nix
@@ -7,7 +7,7 @@
   libxcrypt,
   nixosTests,
 
-  withPAM ? true,
+  withPAM ? lib.meta.availableOn stdenv.hostPlatform pam,
   withTimestamp ? true,
 }:
 
