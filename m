From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] corefonts: move fonts to srcs instead of env
Date: Mon, 22 Jun 2026 19:34:52 +0000
Message-ID: <534354.patch.c7f5c3be88a4@nixpkgs.nixlore.dev>
In-Reply-To: <534354@nixpkgs.nixlore.dev>
References: <534354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534354/commits/c7f5c3be88a493d46cd472402f2c82f1c01e82aa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corefonts/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/co/corefonts/package.nix b/pkgs/by-name/co/corefonts/package.nix
index 9ec938011436..389ea822e710 100644
--- a/pkgs/by-name/co/corefonts/package.nix
+++ b/pkgs/by-name/co/corefonts/package.nix
@@ -67,15 +67,13 @@ stdenv.mkDerivation {
   pname = "corefonts";
   version = "1";
 
-  env.exes = toString (
-    map (
-      { name, hash }:
-      fetchurl {
-        url = "mirror://sourceforge/corefonts/the%20fonts/final/${name}32.exe";
-        inherit hash;
-      }
-    ) fonts
-  );
+  srcs = map (
+    { name, hash }:
+    fetchurl {
+      url = "mirror://sourceforge/corefonts/the%20fonts/final/${name}32.exe";
+      inherit hash;
+    }
+  ) fonts;
 
   nativeBuildInputs = [
     cabextract
@@ -84,7 +82,7 @@ stdenv.mkDerivation {
 
   unpackPhase = ''
     runHook preUnpack
-    for i in $exes; do
+    for i in "''${srcs[@]}"; do
       cabextract --lowercase $i
     done
     cabextract --lowercase viewer1.cab
