From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.eio-ssl: fix build
Date: Fri, 07 Aug 2026 12:11:08 +0000
Message-ID: <550157.patch.81ca649c114f@nixpkgs.nixlore.dev>
In-Reply-To: <550157@nixpkgs.nixlore.dev>
References: <550157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550157/commits/81ca649c114fb5c7cd623b5701c9550745cae724
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eio-ssl/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/ocaml-modules/eio-ssl/default.nix b/pkgs/development/ocaml-modules/eio-ssl/default.nix
index 185f409598b2..55a72a16b07f 100644
--- a/pkgs/development/ocaml-modules/eio-ssl/default.nix
+++ b/pkgs/development/ocaml-modules/eio-ssl/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildDunePackage,
   fetchurl,
+  fetchpatch,
   eio,
   ssl,
 }:
@@ -15,6 +16,13 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-m4CiUQtXVSMfLthbDsAftpiOsr24I5IGiU1vv7Rz8go=";
   };
 
+  patches =
+    # Compatibility with eio 1.4
+    lib.optional (lib.versionAtLeast eio.version "1.4") (fetchpatch {
+      url = "https://github.com/anmonteiro/eio-ssl/commit/8cf6bccd2c272445d1dc93eb1d65e965f95646d4.patch";
+      hash = "sha256-NnwWDhr5H70EFVK+1/qbIA+srJHjxSvtWvakBXnrZMI=";
+    });
+
   propagatedBuildInputs = [
     eio
     ssl
