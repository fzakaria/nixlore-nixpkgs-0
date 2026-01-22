From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/81] ocamlPackages.gd: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:32:54 +0000
Message-ID: <482503.patch.8b0475de5bda@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/8b0475de5bda8e4d16d295d5287c5b0ce31afe3f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gd/default.nix b/pkgs/development/ocaml-modules/gd/default.nix
index 5b924af2bbb7..66671eb2d78f 100644
--- a/pkgs/development/ocaml-modules/gd/default.nix
+++ b/pkgs/development/ocaml-modules/gd/default.nix
@@ -6,14 +6,14 @@
   gd,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "gd";
   version = "1.1";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-gd";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-78cqxVEappTybRLk7Y6vW1POvZKFIxtGNVcmkKq9GEE=";
   };
 
@@ -26,4 +26,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ dandellion ];
   };
-}
+})
