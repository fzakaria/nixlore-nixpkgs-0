From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvm-libs: migrate to finalAttrs
Date: Wed, 21 Jan 2026 08:30:41 +0000
Message-ID: <482214.patch.339a85107b1c@nixpkgs.nixlore.dev>
In-Reply-To: <482214@nixpkgs.nixlore.dev>
References: <482214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482214/commits/339a85107b1c9db9894426fc8c48a088a2464154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-libs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index d973f4125015..cda5cebaec15 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -24,14 +24,14 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gvm-libs";
   version = "22.35.2";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-libs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DVYU+6hUps2nwgkTWu228wVYtke4oDFUqXM73DEN6LM=";
   };
 
@@ -73,9 +73,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Libraries module for the Greenbone Vulnerability Management Solution";
     homepage = "https://github.com/greenbone/gvm-libs";
-    changelog = "https://github.com/greenbone/gvm-libs/releases/tag/${src.tag}";
-    license = with lib.licenses; [ gpl2Plus ];
+    changelog = "https://github.com/greenbone/gvm-libs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
     platforms = lib.platforms.linux;
   };
-}
+})
