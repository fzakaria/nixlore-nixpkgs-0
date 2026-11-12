From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.blastem: enable on all Linux platforms
Date: Thu, 12 Nov 2026 13:28:02 +0000
Message-ID: <587198.patch.6832b9f66b67@nixpkgs.nixlore.dev>
In-Reply-To: <587198@nixpkgs.nixlore.dev>
References: <587198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587198/commits/6832b9f66b678ba7f99003e84f2a1d9fa790a4dc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's Makefile now builds the generated (non-JIT) 68K/Z80 cores
on non-x86 CPUs, so the core is no longer x86-only.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/blastem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index 9aa1fb578a7d..baae77caca4e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -22,6 +22,6 @@ mkLibretroCore {
     description = "Port of BlastEm to libretro";
     homepage = "https://github.com/libretro/blastem";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.x86;
+    platforms = lib.platforms.linux;
   };
 }
