From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Get rid of with lib.
Date: Mon, 08 Dec 2025 06:01:15 +0000
Message-ID: <468885.patch.35f33feb746c@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/35f33feb746c350db68057d46940b1f053d6c60b
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
index c32e337ee308..8127deb28b37 100644
--- a/pkgs/by-name/co/commandbox/package.nix
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -27,11 +27,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta =  {
     description = "CommandBox CFML CLI, package manager, and embedded CFML server";
     homepage    = "https://www.ortussolutions.com/products/commandbox";
-    license     = licenses.asl20;
-    platforms   = platforms.linux;
+    license     = lib.licenses.asl20;
+    platforms   = lib.platforms.linux;
     mainProgram = "box";
     maintainers = [ ];
   };
