From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] aeolus: switch to replace-fail
Date: Tue, 21 Apr 2026 16:35:30 +0000
Message-ID: <512135.patch.c517bfead91c@nixpkgs.nixlore.dev>
In-Reply-To: <512135@nixpkgs.nixlore.dev>
References: <512135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512135/commits/c517bfead91c293408f4ba33d089e5b6d8d3055b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeolus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index 6242734f9045..5ecb4643828c 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i source/Makefile -e /ldconfig/d
-    substituteInPlace source/main.cc --replace /etc/ "$out/etc/"
+    substituteInPlace source/main.cc --replace-fail /etc/ "$out/etc/"
   '';
 
   preBuild = "cd source";
