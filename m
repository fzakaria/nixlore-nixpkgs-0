From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.21.1 -> 3.24.0
Date: Thu, 28 May 2026 19:21:04 +0000
Message-ID: <525323.patch.ae10e68c64c9@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323/commits/ae10e68c64c94bef76b0410fa0c34a442fd6a824
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/by-name/du/dune/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dune/package.nix b/pkgs/by-name/du/dune/package.nix
index 2a5b9122740a..ada047dd9af5 100644
--- a/pkgs/by-name/du/dune/package.nix
+++ b/pkgs/by-name/du/dune/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   buildPackages,
-  version ? "3.21.1",
+  version ? "3.24.0_alpha0",
 }:
 let
   # needed for pkgsStatic
@@ -17,11 +17,14 @@ stdenv.mkDerivation {
     url =
       let
         sfx = lib.optionalString (lib.versions.major version == "2") "site-";
+        # Pre-release tarballs are named with a "." separator (dune-3.24.0.alpha0.tbz)
+        # while the git tag uses "_" (3.24.0_alpha0).
+        filenameVersion = builtins.replaceStrings [ "_" ] [ "." ] version;
       in
-      "https://github.com/ocaml/dune/releases/download/${version}/dune-${sfx}${version}.tbz";
+      "https://github.com/ocaml/dune/releases/download/${version}/dune-${sfx}${filenameVersion}.tbz";
     hash =
       {
-        "3.21.1" = "sha256-hPeoLG2ApxJPOEfppInoDPvq+3vtNXOsAShu9W/QjZQ=";
+        "3.24.0_alpha0" = "sha256-hH6Rhac4ehY+OahA8wC2A53CxXiHT72KH00LYUA3mFw=";
         "2.9.3" = "sha256:1ml8bxym8sdfz25bx947al7cvsi2zg5lcv7x9w6xb01cmdryqr9y";
       }
       ."${version}";
