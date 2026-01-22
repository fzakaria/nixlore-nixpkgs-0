From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/81] ocamlPackages.eio-ssl: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:36 +0000
Message-ID: <482503.patch.22c9a05259dd@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/22c9a05259ddaca6ebb5d39a88b220bb6ec57dc3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio-ssl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eio-ssl/default.nix b/pkgs/development/ocaml-modules/eio-ssl/default.nix
index 01834cfb612c..185f409598b2 100644
--- a/pkgs/development/ocaml-modules/eio-ssl/default.nix
+++ b/pkgs/development/ocaml-modules/eio-ssl/default.nix
@@ -6,12 +6,12 @@
   ssl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "eio-ssl";
   version = "0.3.0";
 
   src = fetchurl {
-    url = "https://github.com/anmonteiro/eio-ssl/releases/download/${version}/eio-ssl-${version}.tbz";
+    url = "https://github.com/anmonteiro/eio-ssl/releases/download/${finalAttrs.version}/eio-ssl-${finalAttrs.version}.tbz";
     hash = "sha256-m4CiUQtXVSMfLthbDsAftpiOsr24I5IGiU1vv7Rz8go=";
   };
 
@@ -25,4 +25,4 @@ buildDunePackage rec {
     description = "OpenSSL binding to EIO";
     license = lib.licenses.lgpl21;
   };
-}
+})
