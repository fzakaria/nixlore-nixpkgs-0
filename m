From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anup: use finalAttrs
Date: Thu, 26 Nov 2026 14:59:22 +0000
Message-ID: <593675.patch.81c735439135@nixpkgs.nixlore.dev>
In-Reply-To: <593675@nixpkgs.nixlore.dev>
References: <593675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593675/commits/81c735439135723bfebe4be151852ae17de33391
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anup/package.nix b/pkgs/by-name/an/anup/package.nix
index 011e879aa765..49969035518a 100644
--- a/pkgs/by-name/an/anup/package.nix
+++ b/pkgs/by-name/an/anup/package.nix
@@ -7,14 +7,14 @@
   xdg-utils,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anup";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "jonathanlmc";
     repo = "anup";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-4pXF4p4K8+YihVB9NdgT6bOidmQEgWXUbcbvgXJ0IDA=";
   };
 
@@ -32,4 +32,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ natto1784 ];
     mainProgram = "anup";
   };
-}
+})
