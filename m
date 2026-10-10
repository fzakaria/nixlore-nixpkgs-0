From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdsh: migrate to finalAttrs
Date: Sat, 10 Oct 2026 16:09:10 +0000
Message-ID: <572533.patch.b9bf3e27f532@nixpkgs.nixlore.dev>
In-Reply-To: <572533@nixpkgs.nixlore.dev>
References: <572533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572533/commits/b9bf3e27f532e3cd7cb2bac50803cd9f24595d3c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pdsh/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
index 6f83f58f70c3..b8bf8873a8ef 100644
--- a/pkgs/tools/networking/pdsh/default.nix
+++ b/pkgs/tools/networking/pdsh/default.nix
@@ -11,12 +11,12 @@
   slurmSupport ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pdsh";
   version = "2.36";
 
   src = fetchurl {
-    url = "https://github.com/chaos/pdsh/releases/download/pdsh-${version}/pdsh-${version}.tar.gz";
+    url = "https://github.com/chaos/pdsh/releases/download/pdsh-${finalAttrs.version}/pdsh-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-pmEJXOUd1fsF45jPXQ4dYxVxI5WEQfbTUSvPGn0lxRc=";
   };
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   # Do not use git to derive a version.
   postPatch = ''
-    sed -i 's/m4_esyscmd(\[git describe.*/[${version}])/' configure.ac
+    sed -i 's/m4_esyscmd(\[git describe.*/[${finalAttrs.version}])/' configure.ac
   '';
 
   preConfigure = ''
@@ -66,4 +66,4 @@ stdenv.mkDerivation rec {
 
     platforms = lib.platforms.unix;
   };
-}
+})
