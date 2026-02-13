From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] pinecone: mark broken
Date: Fri, 13 Feb 2026 15:48:18 +0000
Message-ID: <490142.patch.56b0a0e87e1e@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/56b0a0e87e1ebd06cc685896bbabc2d23c680f31
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build with supported Go versions.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/pi/pinecone/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinecone/package.nix b/pkgs/by-name/pi/pinecone/package.nix
index f6090a85dfcf..58cf9c40b5a2 100644
--- a/pkgs/by-name/pi/pinecone/package.nix
+++ b/pkgs/by-name/pi/pinecone/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-buildGo124Module {
+buildGoModule {
   pname = "pinecone";
   version = "0.11.0-unstable-2025-03-04";
 
@@ -23,5 +23,6 @@ buildGo124Module {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ networkexception ];
     mainProgram = "pinecone";
+    broken = true;
   };
 }
