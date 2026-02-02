From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-top: remove let binding
Date: Mon, 02 Feb 2026 00:16:10 +0000
Message-ID: <486102.patch.15fbf6fb40f4@nixpkgs.nixlore.dev>
In-Reply-To: <486102@nixpkgs.nixlore.dev>
References: <486102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486102/commits/15fbf6fb40f41282b05a587b87df8575a030a067
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocaml-top/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/ocaml-top/package.nix b/pkgs/by-name/oc/ocaml-top/package.nix
index dd9bed5dd17b..3c610b212075 100644
--- a/pkgs/by-name/oc/ocaml-top/package.nix
+++ b/pkgs/by-name/oc/ocaml-top/package.nix
@@ -4,11 +4,7 @@
   ocamlPackages,
 }:
 
-let
-  inherit (ocamlPackages) buildDunePackage lablgtk3-sourceview3 ocp-index;
-in
-
-buildDunePackage rec {
+ocamlPackages.buildDunePackage rec {
   pname = "ocaml-top";
   version = "1.2.0";
 
@@ -20,8 +16,8 @@ buildDunePackage rec {
   };
 
   buildInputs = [
-    lablgtk3-sourceview3
-    ocp-index
+    ocamlPackages.lablgtk3-sourceview3
+    ocamlPackages.ocp-index
   ];
 
   meta = {
