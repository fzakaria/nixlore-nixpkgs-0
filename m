From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/87] ocamlPackages.melange-json: migrate to finalAttrs
Date: Thu, 22 Jan 2026 15:31:24 +0000
Message-ID: <482714.patch.3ff9c0610fe4@nixpkgs.nixlore.dev>
In-Reply-To: <482714@nixpkgs.nixlore.dev>
References: <482714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482714/commits/3ff9c0610fe4399ca54f7ae9350132ae979bc3af
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/melange-json/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
index aa4df6c9ca33..1f0fc5ef4f2a 100644
--- a/pkgs/development/ocaml-modules/melange-json/default.nix
+++ b/pkgs/development/ocaml-modules/melange-json/default.nix
@@ -7,13 +7,13 @@
   ppxlib,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "melange-json";
   version = "2.0.0";
   src = fetchFromGitHub {
     owner = "melange-community";
     repo = "melange-json";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-vgcvPRc2vEHE1AtHyttvs1T0LcoeTOFfmPUCz95goT0=";
   };
 
@@ -29,4 +29,4 @@ buildDunePackage rec {
       lib.maintainers.vog
     ];
   };
-}
+})
