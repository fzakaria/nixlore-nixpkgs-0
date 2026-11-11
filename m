From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: enable on aarch64-linux
Date: Wed, 11 Nov 2026 22:38:10 +0000
Message-ID: <586948.patch.a6949471ea8e@nixpkgs.nixlore.dev>
In-Reply-To: <586948@nixpkgs.nixlore.dev>
References: <586948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586948/commits/a6949471ea8ece493ca36c77dd393421766b3079
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NEON build failure (uint32x4_t -> int32x4_t in Common/Math/CrossSIMD.h)
was fixed upstream by wrapping the compares in vreinterpretq_s32_u32.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index 9bd5a6e92351..68ed42a235bc 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -51,9 +51,5 @@ mkLibretroCore {
     description = "PPSSPP libretro port";
     homepage = "https://github.com/hrydgard/ppsspp";
     license = lib.licenses.gpl2Plus;
-    badPlatforms = [
-      # error: cannot convert 'uint32x4_t' to 'int' in initialization
-      "aarch64-linux"
-    ];
   };
 }
