From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests/kismet: add nettools to environment
Date: Sun, 26 Oct 2025 00:33:22 +0000
Message-ID: <455673.patch.436ca6d2f146@nixpkgs.nixlore.dev>
In-Reply-To: <455673@nixpkgs.nixlore.dev>
References: <455673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455673/commits/436ca6d2f146cbb4080b5bbd0cd7dcac097b703c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kismet.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/kismet.nix b/nixos/tests/kismet.nix
index 878a341cedea..b4f2aac21184 100644
--- a/nixos/tests/kismet.nix
+++ b/nixos/tests/kismet.nix
@@ -69,7 +69,7 @@ in
         };
 
       station =
-        { config, ... }:
+        { config, pkgs, ... }:
         {
           networking.interfaces.eth1.ipv4.addresses = lib.mkForce [
             {
@@ -98,10 +98,11 @@ in
               inherit serverAddress;
             };
           };
+          environment.systemPackages = [ pkgs.nettools ];
         };
 
       monitor =
-        { config, ... }:
+        { config, pkgs, ... }:
         {
           networking.interfaces.eth1.ipv4.addresses = lib.mkForce [
             {
@@ -189,10 +190,10 @@ in
             };
           };
 
-          environment.systemPackages = with pkgs; [
+          environment.systemPackages = [
             config.services.kismet.package
             config.services.vwifi.package
-            jq
+            pkgs.jq
           ];
         };
     };
