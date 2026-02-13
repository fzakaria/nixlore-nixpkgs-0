From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] gci: mark broken
Date: Fri, 13 Feb 2026 15:48:09 +0000
Message-ID: <490142.patch.00dd67fd30bf@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/00dd67fd30bfae8b9e265007856da4dcb1ee3419
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build with supported Go versions.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/gc/gci/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gci/package.nix b/pkgs/by-name/gc/gci/package.nix
index 5c4745120c6f..f6c49a055ac0 100644
--- a/pkgs/by-name/gc/gci/package.nix
+++ b/pkgs/by-name/gc/gci/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
-buildGo124Module rec {
+buildGoModule rec {
   pname = "gci";
   version = "0.13.7";
 
@@ -21,5 +21,6 @@ buildGo124Module rec {
     homepage = "https://github.com/daixiang0/gci";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ krostar ];
+    broken = true;
   };
 }
