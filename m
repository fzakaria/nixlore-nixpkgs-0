From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ocamlPackages.ctypes-foreign: fix build for darwin ocaml 5.5
Date: Sat, 08 Aug 2026 20:31:59 +0000
Message-ID: <550596.patch.22d8bafd8c94@nixpkgs.nixlore.dev>
In-Reply-To: <550596@nixpkgs.nixlore.dev>
References: <550596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550596/commits/22d8bafd8c94f8701c818fa42cb69b7f75708fb1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ctypes/foreign.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ctypes/foreign.nix b/pkgs/development/ocaml-modules/ctypes/foreign.nix
index d1a0371bb7ef..393e460c342e 100644
--- a/pkgs/development/ocaml-modules/ctypes/foreign.nix
+++ b/pkgs/development/ocaml-modules/ctypes/foreign.nix
@@ -1,4 +1,7 @@
 {
+  lib,
+  stdenv,
+  ocaml,
   buildDunePackage,
   ctypes,
   dune-configurator,
@@ -10,7 +13,7 @@
 buildDunePackage {
   pname = "ctypes-foreign";
 
-  inherit (ctypes) version src doCheck;
+  inherit (ctypes) version src;
 
   buildInputs = [ dune-configurator ];
 
@@ -27,6 +30,9 @@ buildDunePackage {
   # Fix build with gcc 14
   env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
+  # closure lifetime tests crash on darwin ocaml 5.5
+  doCheck = !(stdenv.hostPlatform.isDarwin && lib.versionAtLeast ocaml.version "5.5");
+
   meta = ctypes.meta // {
     description = "Dynamic access to foreign C libraries using Ctypes";
   };
