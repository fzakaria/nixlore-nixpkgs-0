From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.klayout: 0.30.5 -> 0.30.7
Date: Sat, 28 Mar 2026 12:42:39 +0000
Message-ID: <504362.patch.36b76a15a876@nixpkgs.nixlore.dev>
In-Reply-To: <504362@nixpkgs.nixlore.dev>
References: <504362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362/commits/36b76a15a8760919da4f1f57026b0c0a047f2a31
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/klayout/default.nix | 14 ++++----------
 pkgs/top-level/python-packages.nix                 |  2 +-
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
index 6ce3757ffde7..865e3b114107 100644
--- a/pkgs/development/python-modules/klayout/default.nix
+++ b/pkgs/development/python-modules/klayout/default.nix
@@ -6,7 +6,7 @@
   cython,
   expat,
   fixDarwinDylibNames,
-  fetchFromGitHub,
+  klayout,
   libpng,
   qt6,
   setuptools,
@@ -15,17 +15,11 @@
   zlib,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage {
   pname = "klayout";
-  version = "0.30.5";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "KLayout";
-    repo = "klayout";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WigRictn6CxOPId2YitlEm43vEw+dSRWdoareD9HtMc=";
-  };
+  inherit (klayout) version src;
 
   build-system = [
     cython
@@ -76,4 +70,4 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ fbeffa ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-})
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8ea27bd5b09..2db160cbbba0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8295,7 +8295,7 @@ self: super: with self; {
 
   klaus = callPackage ../development/python-modules/klaus { };
 
-  klayout = callPackage ../development/python-modules/klayout { };
+  klayout = callPackage ../development/python-modules/klayout { inherit (pkgs) klayout; };
 
   klein = callPackage ../development/python-modules/klein { };
 
