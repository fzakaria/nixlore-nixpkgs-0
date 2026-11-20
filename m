From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinocchio: don't propagate coal without collisionSupport
Date: Fri, 20 Nov 2026 19:15:02 +0000
Message-ID: <590967.patch.4d691c85a47d@nixpkgs.nixlore.dev>
In-Reply-To: <590967@nixpkgs.nixlore.dev>
References: <590967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590967/commits/4d691c85a47d2c9ed32e3fb4afdba494b6de06f0
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinocchio/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index b16327562362..0ac76fb93eba 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     boost
-    coal
     console-bridge
     eigen
     urdfdom
@@ -98,7 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit casadiSupport collisionSupport;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Fast and flexible implementation of Rigid Body Dynamics algorithms and their analytical derivatives";
