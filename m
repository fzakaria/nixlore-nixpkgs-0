From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/81] ocamlPackages.curses: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:59 +0000
Message-ID: <482503.patch.f05087859455@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/f05087859455b8a90396627a5fda9c373c084929
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/curses/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/curses/default.nix b/pkgs/development/ocaml-modules/curses/default.nix
index dea0a2f0d985..fc16e9ac7f1f 100644
--- a/pkgs/development/ocaml-modules/curses/default.nix
+++ b/pkgs/development/ocaml-modules/curses/default.nix
@@ -7,7 +7,7 @@
   pkg-config,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "curses";
   version = "1.0.11";
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "mbacarella";
     repo = "curses";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-tjBOv7RARDzBShToNLL9LEaU/Syo95MfwZunFsyN4/Q=";
   };
 
@@ -29,7 +29,7 @@ buildDunePackage rec {
     description = "OCaml Bindings to curses/ncurses";
     homepage = "https://github.com/mbacarella/curses";
     license = lib.licenses.lgpl21Plus;
-    changelog = "https://github.com/mbacarella/curses/raw/${version}/CHANGES";
+    changelog = "https://github.com/mbacarella/curses/raw/${finalAttrs.version}/CHANGES";
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
