From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] ocamlPackages.oidc: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:04 +0000
Message-ID: <482768.patch.1cbe36d2b633@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/1cbe36d2b633aacf5de274c21bd938c965a334f0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/oidc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/oidc/default.nix b/pkgs/development/ocaml-modules/oidc/default.nix
index 45a739528262..3e33605156ef 100644
--- a/pkgs/development/ocaml-modules/oidc/default.nix
+++ b/pkgs/development/ocaml-modules/oidc/default.nix
@@ -7,12 +7,12 @@
   junit_alcotest,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "oidc";
   version = "0.2.0";
 
   src = fetchurl {
-    url = "https://github.com/ulrikstrid/ocaml-oidc/releases/download/v${version}/${pname}-v${version}.tbz";
+    url = "https://github.com/ulrikstrid/ocaml-oidc/releases/download/v${finalAttrs.version}/oidc-v${finalAttrs.version}.tbz";
     hash = "sha256-NE/OW5BesVWhYfTmh3jP+A0TGML7m/Nw+tnafjMCIFo=";
   };
 
@@ -36,4 +36,4 @@ buildDunePackage rec {
       marijanp
     ];
   };
-}
+})
