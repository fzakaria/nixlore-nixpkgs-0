From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] ocamlPackages.junit: migrate to finalAttrs
Date: Wed, 13 May 2026 12:17:33 +0000
Message-ID: <519772.patch.b8e16f46e583@nixpkgs.nixlore.dev>
In-Reply-To: <519772@nixpkgs.nixlore.dev>
References: <519772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519772/commits/b8e16f46e5838a4d9c929d3909101953fc6d525c
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/junit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/junit/default.nix b/pkgs/development/ocaml-modules/junit/default.nix
index 59a6404ecac9..aaae36cf8d10 100644
--- a/pkgs/development/ocaml-modules/junit/default.nix
+++ b/pkgs/development/ocaml-modules/junit/default.nix
@@ -6,12 +6,12 @@
   tyxml,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "junit";
   version = "2.3.0";
 
   src = fetchurl {
-    url = "https://github.com/Khady/ocaml-junit/releases/download/${version}/junit-${version}.tbz";
+    url = "https://github.com/Khady/ocaml-junit/releases/download/${finalAttrs.version}/junit-${finalAttrs.version}.tbz";
     hash = "sha256-j+4lfuQEWq8z8ik/zfA5phWqv8km+tGEzqG/63cbhTM=";
   };
 
@@ -28,4 +28,4 @@ buildDunePackage rec {
     maintainers = [ ];
     homepage = "https://github.com/Khady/ocaml-junit";
   };
-}
+})
