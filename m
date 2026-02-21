From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "mailman: pin to python312 for django 4.2 support"
Date: Sat, 21 Feb 2026 15:28:27 +0000
Message-ID: <492807.patch.a0f2f70a182e@nixpkgs.nixlore.dev>
In-Reply-To: <492807@nixpkgs.nixlore.dev>
References: <492807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492807/commits/a0f2f70a182e1a4ba55112500c85ba0c21c5808c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bc05bb58518d2936e38852c03c26e5089efce530.

We're now using Django 5.2.
---
 pkgs/servers/mail/mailman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
index 290bb4e1a1e0..3295bdbb68d6 100644
--- a/pkgs/servers/mail/mailman/default.nix
+++ b/pkgs/servers/mail/mailman/default.nix
@@ -1,7 +1,7 @@
 {
   newScope,
   lib,
-  python312,
+  python3,
 }:
 
 let
@@ -13,7 +13,7 @@ let
     {
       callPackage = newScope self;
 
-      python3 = callPackage ./python.nix { python3 = python312; };
+      python3 = callPackage ./python.nix { inherit python3; };
 
       hyperkitty = callPackage ./hyperkitty.nix { };
 
