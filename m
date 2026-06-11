From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.timedesc:_3.1.0_=E2=86=92_3.1.2?=
Date: Thu, 11 Jun 2026 12:37:53 +0000
Message-ID: <530714.patch.5b031c1bffa6@nixpkgs.nixlore.dev>
In-Reply-To: <530714@nixpkgs.nixlore.dev>
References: <530714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530714/commits/5b031c1bffa69631340ad29f5b8f4b1f63d1e5fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/timedesc/default.nix | 10 +++++-----
 pkgs/development/ocaml-modules/timedesc/tzlocal.nix |  2 --
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/timedesc/default.nix b/pkgs/development/ocaml-modules/timedesc/default.nix
index 5d46988949d0..c0ff0b6897c2 100644
--- a/pkgs/development/ocaml-modules/timedesc/default.nix
+++ b/pkgs/development/ocaml-modules/timedesc/default.nix
@@ -9,13 +9,13 @@
   timedesc-tzlocal,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "timedesc";
-  version = "3.1.0";
+  version = "3.1.2";
 
   src = fetchurl {
-    url = "https://github.com/daypack-dev/timere/releases/download/timedesc-${version}/timedesc-${version}.tar.gz";
-    hash = "sha256-nEachJymJC8TP/Ha2rOFU3n09rxVlIZYmgQnYiNCiHE=";
+    url = "https://github.com/daypack-dev/timere/releases/download/timedesc-${finalAttrs.version}/timedesc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-hXdijGY0qu+pLR2XtK/KL9gXvCstbZedo1379lqA1r0=";
   };
 
   sourceRoot = ".";
@@ -34,4 +34,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/timedesc/tzlocal.nix b/pkgs/development/ocaml-modules/timedesc/tzlocal.nix
index 5d4cabd3b493..1f50c00413f2 100644
--- a/pkgs/development/ocaml-modules/timedesc/tzlocal.nix
+++ b/pkgs/development/ocaml-modules/timedesc/tzlocal.nix
@@ -8,8 +8,6 @@ buildDunePackage {
 
   inherit (timedesc) version src sourceRoot;
 
-  minimalOCamlVersion = "4.08";
-
   meta = timedesc.meta // {
     description = "Virtual library for Timedesc local time zone detection backends";
   };
