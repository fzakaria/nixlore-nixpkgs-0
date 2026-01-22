From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/87] ocamlPackages.hack_parallel: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:30:22 +0000
Message-ID: <482714.patch.702364d303af@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/702364d303af750dce20ad0c9c2ba68d97265e8d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/hack_parallel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
index f7fb5ace45bc..34ca7bff9d31 100644
--- a/pkgs/development/ocaml-modules/hack_parallel/default.nix
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -7,7 +7,7 @@
   pkg-config,
   sqlite,
 }:
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "hack_parallel";
   version = "1.0.1";
   minimalOCamlVersion = "4.08";
@@ -15,7 +15,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "rvantonder";
     repo = "hack_parallel";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "0qjlkw35r4q2cm0n2x0i73zvx1xgrp6axaia2nm8zxpm49mid629";
   };
 
@@ -51,4 +51,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     homepage = "https://github.com/rvantonder/hack_parallel";
   };
-}
+})
