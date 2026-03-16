From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] framac: 31.0 -> 32.0
Date: Mon, 16 Mar 2026 12:40:58 +0000
Message-ID: <500387.patch.f8997124b69e@nixpkgs.nixlore.dev>
In-Reply-To: <500387@nixpkgs.nixlore.dev>
References: <500387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500387/commits/f8997124b69e2f3f7689962fca002cb208504450
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framac/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/framac/package.nix b/pkgs/by-name/fr/framac/package.nix
index ea5adb45c59b..e1d610d45c07 100644
--- a/pkgs/by-name/fr/framac/package.nix
+++ b/pkgs/by-name/fr/framac/package.nix
@@ -45,14 +45,14 @@ let
   ocamlpath = lib.concatMapStringsSep ":" mkocamlpath runtimeDeps;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "frama-c";
-  version = "31.0";
-  slang = "Gallium";
+  version = "32.0";
+  slang = "Germanium";
 
   src = fetchurl {
-    url = "https://frama-c.com/download/frama-c-${version}-${slang}.tar.gz";
-    hash = "sha256-qUOE8A1TeRy7S02Dq0Fge8cZYtQkYfAtcRFsT/bcpWc=";
+    url = "https://frama-c.com/download/frama-c-${finalAttrs.version}-${finalAttrs.slang}.tar.gz";
+    hash = "sha256-rQNWLRpS0cIAkS0OhLxwDnov+ju14yqi81fIzUljDHs=";
   };
 
   preConfigure = ''
@@ -92,6 +92,7 @@ stdenv.mkDerivation rec {
     ppx_deriving
     ppx_deriving_yaml
     ppx_deriving_yojson
+    ppx_inline_test
     gdk-pixbuf
     unionFind
   ];
@@ -140,4 +141,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     broken = !lib.versionAtLeast ocamlPackages.ocaml.version "4.14";
   };
-}
+})
