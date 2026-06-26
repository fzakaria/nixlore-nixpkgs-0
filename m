From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] ldacbt: restore previous little endian comment wording
Date: Fri, 26 Jun 2026 23:17:33 +0000
Message-ID: <535855.patch.41633c73d0a8@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855/commits/41633c73d0a8547342e4aebaae574fe40a36b20b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was made less clear in the rewrite.
---
 pkgs/by-name/ld/ldacbt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ldacbt/package.nix b/pkgs/by-name/ld/ldacbt/package.nix
index 007000dcbd24..67f5bc7eb8f8 100644
--- a/pkgs/by-name/ld/ldacbt/package.nix
+++ b/pkgs/by-name/ld/ldacbt/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Sony LDAC Bluetooth decoder library (from AOSP via open-vela)";
     homepage = "https://github.com/open-vela/external_libldac";
     license = lib.licenses.asl20;
-    # LDAC bitstream format assumes LE; source has endian checks
+    # libldac code detects & #error's out on non-LE byte order
     platforms = lib.platforms.littleEndian;
     maintainers = with lib.maintainers; [ qweered ];
   };
