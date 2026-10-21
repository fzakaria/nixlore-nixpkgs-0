From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.asetmap: fix broken package due to bad merge resolution
Date: Wed, 21 Oct 2026 12:15:14 +0000
Message-ID: <576808.patch.b7fe01f87b52@nixpkgs.nixlore.dev>
In-Reply-To: <576808@nixpkgs.nixlore.dev>
References: <576808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576808/commits/b7fe01f87b52075ac92f177cf29136b1b681e744
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/asetmap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asetmap/default.nix b/pkgs/development/ocaml-modules/asetmap/default.nix
index 85f7fcd4c8bf..9a3f1db1eb2a 100644
--- a/pkgs/development/ocaml-modules/asetmap/default.nix
+++ b/pkgs/development/ocaml-modules/asetmap/default.nix
@@ -4,15 +4,15 @@
   buildTopkgPackage,
 }:
 
-buildTopkgPackage (finalAttrs: {
+buildTopkgPackage rec {
   pname = "asetmap";
   version = "0.8.1";
   src = fetchurl {
-    url = "https://github.com/dbuenzli/asetmap/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    url = "https://github.com/dbuenzli/asetmap/archive/refs/tags/v${version}.tar.gz";
     hash = "sha256-MrskBpIs2X1p0YdmSfZX75UOTXFRRxO5jeR2YSbwMxQ=";
   };
 
   meta = {
     license = lib.licenses.isc;
   };
-})
+}
