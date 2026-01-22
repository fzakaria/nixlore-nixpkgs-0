From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] ocamlPackages.ogg: migrate to finalAttrs
Date: Thu, 22 Jan 2026 18:30:02 +0000
Message-ID: <482768.patch.2a09c4ae1828@nixpkgs.nixlore.dev>
In-Reply-To: <482768@nixpkgs.nixlore.dev>
References: <482768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482768/commits/2a09c4ae1828bf8e867f4fa8b35237e2b2f39b70
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ogg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ogg/default.nix b/pkgs/development/ocaml-modules/ogg/default.nix
index 8b00e3c8850e..23b258476b34 100644
--- a/pkgs/development/ocaml-modules/ogg/default.nix
+++ b/pkgs/development/ocaml-modules/ogg/default.nix
@@ -6,14 +6,14 @@
   libogg,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ogg";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-xiph";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mVMuPPjQRfwtQqpoUaEtTilMcGO0MJ4xiOd0D7ucOEQ=";
   };
 
@@ -28,4 +28,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ dandellion ];
   };
-}
+})
