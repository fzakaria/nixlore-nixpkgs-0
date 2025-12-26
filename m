From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mailman: pin to python312 for django 4.2 support
Date: Fri, 26 Dec 2025 16:55:21 +0000
Message-ID: <474380.patch.bc05bb58518d@nixpkgs.nixlore.dev>
In-Reply-To: <474380@nixpkgs.nixlore.dev>
References: <474380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474380/commits/bc05bb58518d2936e38852c03c26e5089efce530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
index 3295bdbb68d6..290bb4e1a1e0 100644
--- a/pkgs/servers/mail/mailman/default.nix
+++ b/pkgs/servers/mail/mailman/default.nix
@@ -1,7 +1,7 @@
 {
   newScope,
   lib,
-  python3,
+  python312,
 }:
 
 let
@@ -13,7 +13,7 @@ let
     {
       callPackage = newScope self;
 
-      python3 = callPackage ./python.nix { inherit python3; };
+      python3 = callPackage ./python.nix { python3 = python312; };
 
       hyperkitty = callPackage ./hyperkitty.nix { };
 
