From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish{60,77}Packages: eval in ci
Date: Fri, 16 Jan 2026 22:43:32 +0000
Message-ID: <480834.patch.a0dca31d2420@nixpkgs.nixlore.dev>
In-Reply-To: <480834@nixpkgs.nixlore.dev>
References: <480834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480834/commits/a0dca31d2420191d9ffdea429edc9f084f48c501
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These package sets have already failed evaluation multiple times.
Let's just test them in CI so that it does not happen again.
---
 pkgs/servers/varnish/packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
index 3e307a566b17..2ba8bc689fcd 100644
--- a/pkgs/servers/varnish/packages.nix
+++ b/pkgs/servers/varnish/packages.nix
@@ -3,9 +3,10 @@
   callPackage,
   varnish60,
   varnish77,
+  lib,
 }:
 {
-  varnish60Packages = rec {
+  varnish60Packages = lib.recurseIntoAttrs rec {
     varnish = varnish60;
     modules = (callPackages ./modules.nix { inherit varnish; }).modules15;
     digest = callPackage ./digest.nix {
@@ -19,7 +20,7 @@
       sha256 = "1n94slrm6vn3hpymfkla03gw9603jajclg84bjhwb8kxsk3rxpmk";
     };
   };
-  varnish77Packages = rec {
+  varnish77Packages = lib.recurseIntoAttrs rec {
     varnish = varnish77;
     modules = (callPackages ./modules.nix { inherit varnish; }).modules26;
   };
