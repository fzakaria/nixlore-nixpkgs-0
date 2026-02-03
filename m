From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: add pname
Date: Tue, 03 Feb 2026 22:05:44 +0000
Message-ID: <486705.patch.93eba3d97b5b@nixpkgs.nixlore.dev>
In-Reply-To: <486705@nixpkgs.nixlore.dev>
References: <486705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486705/commits/93eba3d97b5b4d9a6b192a6cb746d831259a09f1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathematica/generic.nix |  4 ++--
 pkgs/by-name/ma/mathematica/package.nix | 11 +++++------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 3c38de14a67f..bfcbc0ca8343 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -10,7 +10,7 @@
   # arguments from default.nix
   lang,
   meta,
-  name,
+  pname,
   src,
   version,
   # dependencies
@@ -89,7 +89,7 @@ in
 stdenv.mkDerivation {
   inherit
     meta
-    name
+    pname
     src
     version
     ;
diff --git a/pkgs/by-name/ma/mathematica/package.nix b/pkgs/by-name/ma/mathematica/package.nix
index e0bdd7b0f1ce..62ce806a98b0 100644
--- a/pkgs/by-name/ma/mathematica/package.nix
+++ b/pkgs/by-name/ma/mathematica/package.nix
@@ -62,14 +62,13 @@ in
 
 callPackage ./generic.nix {
   inherit cudaSupport cudaPackages;
-  inherit (found-version) version lang;
+  inherit (found-version) lang;
   src = if source == null then found-version.src else source;
-  name = (
-    "mathematica"
+  pname = "mathematica";
+  version =
+    found-version.version
     + lib.optionalString cudaSupport "-cuda"
-    + "-${found-version.version}"
-    + lib.optionalString (lang != "en") "-${lang}"
-  );
+    + lib.optionalString (lang != "en") "-${lang}";
   meta = {
     description = "Wolfram Mathematica computational software system";
     homepage = "https://www.wolfram.com/mathematica/";
