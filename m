From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] legitify: mark broken
Date: Fri, 13 Feb 2026 15:48:02 +0000
Message-ID: <490142.patch.d818ca5f2244@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/d818ca5f22448d1f3714d697afd5b8700ce80214
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build with supported Go versions.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/le/legitify/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/legitify/package.nix b/pkgs/by-name/le/legitify/package.nix
index aad374abca4c..b861fb50d964 100644
--- a/pkgs/by-name/le/legitify/package.nix
+++ b/pkgs/by-name/le/legitify/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-buildGo124Module rec {
+buildGoModule rec {
   pname = "legitify";
   version = "1.0.11";
 
@@ -34,5 +34,6 @@ buildGo124Module rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "legitify";
+    broken = true;
   };
 }
