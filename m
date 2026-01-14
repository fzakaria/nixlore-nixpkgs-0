From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] csound: 6.18.1-unstable-2024-07-02 -> 7.0.0-beta.10
Date: Wed, 14 Jan 2026 11:13:32 +0000
Message-ID: <480008.patch.d90e3441a3bd@nixpkgs.nixlore.dev>
In-Reply-To: <480008@nixpkgs.nixlore.dev>
References: <480008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480008/commits/d90e3441a3bdbe1d9396abc351fa27babcac4f97
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csound/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
index 95d836daba40..a129fdcdcb1b 100644
--- a/pkgs/by-name/cs/csound/package.nix
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -24,27 +24,19 @@
   fltk ? null,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "csound";
-  version = "6.18.1-unstable-2024-07-02";
+  version = "7.0.0-beta.10";
 
   hardeningDisable = [ "format" ];
 
   src = fetchFromGitHub {
     owner = "csound";
     repo = "csound";
-    rev = "2536da284dd70ec7272040cb0763f70ae57123c4";
-    sha256 = "sha256-NDYltwmjBsX1DWCjy8/4cXMSl3/mK+HaQHSKUmRR9TI=";
+    tag = finalAttrs.version;
+    hash = "sha256-l3dSVt5rgyj98ZCZltqKAJx/0Afl4R03flLXBcivtwg=";
   };
 
-  patches = [
-    # Fix typo that breaks build
-    (fetchpatch {
-      url = "https://github.com/csound/csound/commit/bb9bafcfa17a87d3733eda1e25a812fd0be08ac6.diff";
-      hash = "sha256-0M047uALPAoyQP0LbfBAybb2DWQ2/6QwZXxUjs1O1fE=";
-    })
-  ];
-
   cmakeFlags = [
     "-DBUILD_CSOUND_AC=0"
   ] # fails to find Score.hpp
@@ -96,4 +88,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
