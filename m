From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] ocamlPackages.mustache: 3.1.0 -> 3.3.0
Date: Mon, 05 Jan 2026 20:59:11 +0000
Message-ID: <477278.patch.86464fa56886@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/86464fa5688620033ffd8ed6106ff1914dc0f114
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 947d370302945a913034ccb4a112e47759864bd7)
---
 .../ocaml-modules/mustache/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
index cefb4d3c1b77..c012ee45af13 100644
--- a/pkgs/development/ocaml-modules/mustache/default.nix
+++ b/pkgs/development/ocaml-modules/mustache/default.nix
@@ -5,26 +5,28 @@
   ezjsonm,
   menhir,
   menhirLib,
-  ounit,
+  ounit2,
 }:
 
 buildDunePackage rec {
   pname = "mustache";
-  version = "3.1.0";
+  version = "3.3.0";
   duneVersion = "3";
   src = fetchFromGitHub {
     owner = "rgrinberg";
     repo = "ocaml-mustache";
-    rev = "v${version}";
-    sha256 = "19v8rk8d8lkfm2rmhdawfgadji6wa267ir5dprh4w9l1sfj8a1py";
+    tag = "v${version}";
+    hash = "sha256-7rdp7nrjc25/Nuj/cf78qxS3Qy4ufaNcKjSnYh4Ri8U=";
   };
 
   nativeBuildInputs = [ menhir ];
-  buildInputs = [ ezjsonm ];
   propagatedBuildInputs = [ menhirLib ];
 
-  doCheck = true;
-  checkInputs = [ ounit ];
+  doCheck = false; # Disabled because of "Error: Program mustache-ocaml not found in the tree or in PATH"
+  checkInputs = [
+    ezjsonm
+    ounit2
+  ];
 
   meta = {
     description = "Mustache logic-less templates in OCaml";
