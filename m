From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stanc: 2.37.0 -> 2.38.0
Date: Tue, 13 Jan 2026 21:14:42 +0000
Message-ID: <479820.patch.98b727581520@nixpkgs.nixlore.dev>
In-Reply-To: <479820@nixpkgs.nixlore.dev>
References: <479820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479820/commits/98b727581520371a354b60ec5c427a85d35781e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stanc/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stanc/package.nix b/pkgs/by-name/st/stanc/package.nix
index 9bdab90f50d8..0bad4160a49b 100644
--- a/pkgs/by-name/st/stanc/package.nix
+++ b/pkgs/by-name/st/stanc/package.nix
@@ -6,7 +6,7 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "stanc";
-  version = "2.37.0";
+  version = "2.38.0";
 
   minimalOCamlVersion = "4.12";
 
@@ -14,10 +14,13 @@ ocamlPackages.buildDunePackage rec {
     owner = "stan-dev";
     repo = "stanc3";
     tag = "v${version}";
-    hash = "sha256-d+sInQfnlT1gLbtIRPD+LUZgIdl519OrfvgSNYdYeII=";
+    hash = "sha256-j05PMQKIqkM9UWJzSVnkYWe6d+iUnmFOh1W8pZ7Fdyk=";
   };
 
-  nativeBuildInputs = with ocamlPackages; [ menhir ];
+  nativeBuildInputs = with ocamlPackages; [
+    cmdliner
+    menhir
+  ];
 
   buildInputs = with ocamlPackages; [
     core_unix
@@ -25,7 +28,7 @@ ocamlPackages.buildDunePackage rec {
     ppx_deriving
     fmt
     yojson
-    cmdliner_1
+    cmdliner
   ];
 
   meta = {
