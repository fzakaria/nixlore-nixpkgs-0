From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/81] ocamlPackages.farith: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:47 +0000
Message-ID: <482503.patch.29f52e6708df@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/29f52e6708df40dd49858191a202ba26f1dfa904
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/farith/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/farith/default.nix b/pkgs/development/ocaml-modules/farith/default.nix
index 3840f7881fc1..376b6f286918 100644
--- a/pkgs/development/ocaml-modules/farith/default.nix
+++ b/pkgs/development/ocaml-modules/farith/default.nix
@@ -7,7 +7,7 @@
   zarith,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "farith";
   version = "0.1";
 
@@ -17,7 +17,7 @@ buildDunePackage rec {
     domain = "git.frama-c.com";
     owner = "pub";
     repo = "farith";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9TGKeL3DXKEf2RLpkjOTC8aDQeLKSM9QUIiSkFCQW+8=";
   };
 
@@ -35,4 +35,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl2Only;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
-}
+})
