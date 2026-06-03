From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] dawarich: use default ruby
Date: Wed, 03 Jun 2026 06:03:44 +0000
Message-ID: <527421.patch.11ad12c401b3@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/11ad12c401b36e0b94035eeb62076d07f53c3932
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawarich/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index bb841683497d..599a001bfa05 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -7,7 +7,6 @@
   nixosTests,
   nodejs,
   npmHooks,
-  ruby_3_4,
   stdenv,
   tailwindcss_3,
   gemset ? import ./gemset.nix,
@@ -19,9 +18,6 @@
     inherit (sources) hash;
   },
 }:
-let
-  ruby = ruby_3_4;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dawarich";
   inherit (sources) version;
@@ -50,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dawarichGems = bundlerEnv {
     name = "${finalAttrs.pname}-gems-${finalAttrs.version}";
-    inherit gemset ruby;
+    inherit gemset;
     inherit (finalAttrs) version;
     gemdir = finalAttrs.src;
   };
