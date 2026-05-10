From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i2pd-tools: 2.56.0 -> 2.58.0-unstable-2026-04-29
Date: Sun, 10 May 2026 11:55:53 +0000
Message-ID: <518668.patch.75cdc30cf678@nixpkgs.nixlore.dev>
In-Reply-To: <518668@nixpkgs.nixlore.dev>
References: <518668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518668/commits/75cdc30cf6788f3b9833b7bac5447476724c19df
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PurpleI2P/i2pd-tools/compare/33fce4b087d92ee90653460bbe7a07cdc0c7b121...34944bbd5d0bab34694b1f57edba4b5a783f8b7b
---
 pkgs/by-name/i2/i2pd-tools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/i2/i2pd-tools/package.nix b/pkgs/by-name/i2/i2pd-tools/package.nix
index 1d843f9ff192..62715e96452e 100644
--- a/pkgs/by-name/i2/i2pd-tools/package.nix
+++ b/pkgs/by-name/i2/i2pd-tools/package.nix
@@ -9,15 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "i2pd-tools";
-  version = "2.56.0";
-
-  #tries to access the network during the tests, which fails
+  version = "2.58.0-unstable-2026-04-29";
 
   src = fetchFromGitHub {
     owner = "PurpleI2P";
     repo = "i2pd-tools";
-    rev = "33fce4b087d92ee90653460bbe7a07cdc0c7b121";
-    hash = "sha256-mmCs8AHHKhx1/rDp/Vc1p2W3pufoTa4FcJyJwD919zw=";
+    rev = "34944bbd5d0bab34694b1f57edba4b5a783f8b7b";
+    hash = "sha256-W0khA1uVHmMBQdUwPMo/q64P9I6t6Eatf/KPaamJg7I=";
     fetchSubmodules = true;
   };
 
@@ -26,13 +24,15 @@ stdenv.mkDerivation {
     openssl
     boost
   ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin
     for bin in \
         routerinfo keygen vain keyinfo regaddr \
-        regaddr_3ld regaddralias x25519 famtool autoconf;
+        regaddr_3ld regaddralias x25519 famtool autoconf_i2pd \
+        verifyhost offlinekeys b33address i2pbase64;
     do
       install -Dm755 $bin -t $out/bin
     done
@@ -45,6 +45,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/PurpleI2P/i2pd-tools";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ MulliganSecurity ];
-    mainProgram = "i2pd-tools";
+    platforms = lib.platforms.linux;
   };
 }
