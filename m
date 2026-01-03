From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabridge: fix build with gcc15
Date: Sat, 03 Jan 2026 01:50:05 +0000
Message-ID: <476467.patch.1d73fd16de3e@nixpkgs.nixlore.dev>
In-Reply-To: <476467@nixpkgs.nixlore.dev>
References: <476467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476467/commits/1d73fd16de3e8f1e1f8cf2f894870c39882f2e3b
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #476178
---
 pkgs/applications/emulators/wine/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 4343843d42a8..6ec634d47d82 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -221,6 +221,7 @@ stdenv.mkDerivation (
         )
       )
     );
+    env.NIX_CFLAGS_COMPILE = lib.optionalString (wineRelease == "yabridge") "-std=gnu17";
 
     # Don't shrink the ELF RPATHs in order to keep the extra RPATH
     # elements specified above.
