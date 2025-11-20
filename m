From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printing: fix missing mDNS shared libraries
Date: Thu, 20 Nov 2025 23:04:58 +0000
Message-ID: <463582.patch.3b652cb91a33@nixpkgs.nixlore.dev>
In-Reply-To: <463582@nixpkgs.nixlore.dev>
References: <463582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463582/commits/3b652cb91a33af316303adef2e06c32053410a61
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nssmdns package was not installed
---
 nixos/modules/services/printing/cupsd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index ce0b1159470a..26201ef3dc50 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -10,9 +10,10 @@ with lib;
 let
 
   inherit (pkgs)
+    cups-filters
     cups-pk-helper
     libcupsfilters
-    cups-filters
+    nssmdns
     xdg-utils
     ;
 
@@ -377,6 +378,7 @@ in
     environment.systemPackages = [
       cups.out
       xdg-utils
+      nssmdns # https://github.com/NixOS/nixpkgs/issues/395253
     ]
     ++ optional polkitEnabled cups-pk-helper;
     environment.etc.cups.source = "/var/lib/cups";
