From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/81] ocamlPackages.camlp-streams: migrate to finalAttrs
Date: Thu, 22 Jan 2026 01:31:40 +0000
Message-ID: <482503.patch.955c8c527b91@nixpkgs.nixlore.dev>
In-Reply-To: <482503@nixpkgs.nixlore.dev>
References: <482503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482503/commits/955c8c527b916e46da8df2ed7c9427ccdf65c937
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlp-streams/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlp-streams/default.nix b/pkgs/development/ocaml-modules/camlp-streams/default.nix
index cabccf89e7fc..9457682b189e 100644
--- a/pkgs/development/ocaml-modules/camlp-streams/default.nix
+++ b/pkgs/development/ocaml-modules/camlp-streams/default.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "camlp-streams";
   version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "ocaml";
-    repo = pname;
-    rev = "v${version}";
+    repo = "camlp-streams";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-kHuFBqu0mjFv53sOtmFZcX2reo5ToaOpItP7P53bfGQ=";
   };
 
@@ -21,4 +21,4 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
