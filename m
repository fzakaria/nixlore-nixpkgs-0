From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/81] ocamlPackages.dream: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:26 +0000
Message-ID: <482503.patch.765795cbd84b@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/765795cbd84b80b64497a161f1d16ed489dcce4b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dream/pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dream/pure.nix b/pkgs/development/ocaml-modules/dream/pure.nix
index 884715f67cf3..b22846938242 100644
--- a/pkgs/development/ocaml-modules/dream/pure.nix
+++ b/pkgs/development/ocaml-modules/dream/pure.nix
@@ -10,12 +10,12 @@
   uri,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "dream-pure";
   version = "1.0.0-alpha8";
 
   src = fetchurl {
-    url = "https://github.com/aantron/dream/releases/download/${version}/dream-${version}.tar.gz";
+    url = "https://github.com/aantron/dream/releases/download/${finalAttrs.version}/dream-${finalAttrs.version}.tar.gz";
     hash = "sha256-I+2BKJDAP+XJl0pJYano5iEmvte8fX0UQLhGUslc8pY=";
   };
 
@@ -35,4 +35,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
