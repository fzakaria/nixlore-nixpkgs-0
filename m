From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/81] ocamlPackages.clap: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:47 +0000
Message-ID: <482503.patch.157484b2bbc9@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/157484b2bbc9c6ff3daa2bbaa4fd41f7687a2db8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/clap/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/clap/default.nix b/pkgs/development/ocaml-modules/clap/default.nix
index 8ea75a2c7c70..7735cf2d6249 100644
--- a/pkgs/development/ocaml-modules/clap/default.nix
+++ b/pkgs/development/ocaml-modules/clap/default.nix
@@ -4,7 +4,7 @@
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "clap";
   version = "0.3.0";
 
@@ -12,8 +12,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "rbardou";
-    repo = pname;
-    rev = version;
+    repo = "clap";
+    rev = finalAttrs.version;
     hash = "sha256-IEol27AVYs55ntvNprBxOk3/EsBKAdPkF3Td3w9qOJg=";
   };
 
@@ -21,4 +21,4 @@ buildDunePackage rec {
     description = "Command-Line Argument Parsing, imperative style with a consumption mechanism";
     license = lib.licenses.mit;
   };
-}
+})
