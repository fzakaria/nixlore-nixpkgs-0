From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lv: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:15:38 +0000
Message-ID: <492181.patch.f9c3292aadc8@nixpkgs.nixlore.dev>
In-Reply-To: <492181@nixpkgs.nixlore.dev>
References: <492181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492181/commits/f9c3292aadc8ed75c55e7446afb72a971d962ea4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lv/lv/package.nix b/pkgs/by-name/lv/lv/package.nix
index a60851fa7ba9..b0684b25532b 100644
--- a/pkgs/by-name/lv/lv/package.nix
+++ b/pkgs/by-name/lv/lv/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   # Upstream needs quite a bit of porting to c23:
   #   https://github.com/ttdoda/lv/issues/3
-  NIX_CFLAGS_COMPILE = "-std=gnu17";
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   preAutoreconf = "cd src";
   postAutoreconf = "cd ..";
