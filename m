From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipelight: modernize derivation
Date: Tue, 17 Mar 2026 15:27:06 +0000
Message-ID: <500753.patch.d8cc28922dd5@nixpkgs.nixlore.dev>
In-Reply-To: <500753@nixpkgs.nixlore.dev>
References: <500753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500753/commits/d8cc28922dd58b51a88323dccc0f6505485de25f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipelight/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pipelight/package.nix b/pkgs/by-name/pi/pipelight/package.nix
index 3803e3a1214f..d0b4c77d26e6 100644
--- a/pkgs/by-name/pi/pipelight/package.nix
+++ b/pkgs/by-name/pi/pipelight/package.nix
@@ -20,14 +20,14 @@ let
   stdenv' = stdenv_32bit;
 
 in
-stdenv'.mkDerivation rec {
+stdenv'.mkDerivation (finalAttrs: {
 
   version = "0.2.8.2";
 
   pname = "pipelight";
 
   src = fetchurl {
-    url = "https://bitbucket.org/mmueller2012/pipelight/get/v${version}.tar.gz";
+    url = "https://bitbucket.org/mmueller2012/pipelight/get/v${finalAttrs.version}.tar.gz";
     sha256 = "1kyy6knkr42k34rs661r0f5sf6l1s2jdbphdg89n73ynijqmzjhk";
   };
 
@@ -92,4 +92,4 @@ stdenv'.mkDerivation rec {
     ];
     mainProgram = "pipelight-plugin";
   };
-}
+})
