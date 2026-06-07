From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvespace: migrate to pcre2
Date: Sun, 07 Jun 2026 19:37:53 +0000
Message-ID: <529235.patch.fdd2cb2c49b8@nixpkgs.nixlore.dev>
In-Reply-To: <529235@nixpkgs.nixlore.dev>
References: <529235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529235/commits/fdd2cb2c49b8dd59a034ebef0a438b4b9f35c378
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solvespace/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index bb4700682213..6c777902041b 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -24,7 +24,7 @@
   libthai,
   libxkbcommon,
   pangomm,
-  pcre,
+  pcre2,
   util-linuxMinimal, # provides libmount
   libxtst,
   libxdmcp,
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "solvespace";
   version = "3.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "solvespace";
     repo = "solvespace";
@@ -44,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -70,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libthai
     libxkbcommon
     pangomm
-    pcre
+    pcre2
     util-linuxMinimal
     libpthread-stubs
     libxdmcp
