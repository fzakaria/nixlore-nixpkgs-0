From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coturn: switch to finalAttrs pattern
Date: Thu, 26 Feb 2026 23:54:25 +0000
Message-ID: <494520.patch.5a541e12bb5d@nixpkgs.nixlore.dev>
In-Reply-To: <494520@nixpkgs.nixlore.dev>
References: <494520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494520/commits/5a541e12bb5dda280c8db0c315c026486152c452
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: partial backport of 6b612491068732c34396a47428309ee9f711353e
---
 pkgs/by-name/co/coturn/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index 71143d692017..dd9b4bed60b4 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -12,14 +12,14 @@
   systemdMinimal,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "coturn";
   version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "coturn";
     repo = "coturn";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-YeEyEGtlzzltEssPez7BIS3Wcfd+HgDgmrKyxOVu9PA=";
   };
 
@@ -63,10 +63,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "TURN server";
     homepage = "https://coturn.net/";
-    changelog = "https://github.com/coturn/coturn/blob/${version}/ChangeLog";
+    changelog = "https://github.com/coturn/coturn/blob/${finalAttrs.version}/ChangeLog";
     license = with lib.licenses; [ bsd3 ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ _0x4A6F ];
     broken = stdenv.hostPlatform.isDarwin; # 2018-10-21
   };
-}
+})
