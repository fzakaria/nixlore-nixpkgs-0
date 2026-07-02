From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: expose rustPlatform
Date: Thu, 02 Jul 2026 18:06:46 +0000
Message-ID: <537893.patch.22400349c0f6@nixpkgs.nixlore.dev>
In-Reply-To: <537893@nixpkgs.nixlore.dev>
References: <537893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537893/commits/22400349c0f611575356e9fb48a738c205581ce8
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that the rustc with softfloat core lib can be easily accessed for development purposes
---
 pkgs/by-name/m1/m1n1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 9d03cb8f5057..f33b78f9ac64 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    inherit rustPlatform;
   };
 
   meta = {
