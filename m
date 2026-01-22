From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/81] ocamlPackages.ezjsonm-encoding: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:43 +0000
Message-ID: <482503.patch.19ee77877953@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/19ee7787795399938261dde75ee63ec3fc71a5db
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
index 26423ea19995..190a406725e8 100644
--- a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
@@ -5,12 +5,12 @@
   ezjsonm,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ezjsonm-encoding";
   version = "2.1.0";
 
   src = fetchurl {
-    url = "https://github.com/lthms/ezjsonm-encoding/releases/download/${version}/ezjsonm-encoding-${version}.tbz";
+    url = "https://github.com/lthms/ezjsonm-encoding/releases/download/${finalAttrs.version}/ezjsonm-encoding-${finalAttrs.version}.tbz";
     hash = "sha256-qR8Nn3pL1K33qTBLkElaqsTjLjudtI8IMe0GEK08qW4=";
   };
 
@@ -22,4 +22,4 @@ buildDunePackage rec {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
