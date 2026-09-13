From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] butterfly: modernize
Date: Sun, 13 Sep 2026 16:10:50 +0000
Message-ID: <562933.patch.42e80a44f7b7@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/42e80a44f7b70f613a8707d574117c95ae4ec863
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 5e57df137fba..6979c524d782 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -9,23 +9,20 @@
   dart,
 }:
 
-let
+flutter344.buildFlutterApplication (finalAttrs: {
+  pname = "butterfly";
   version = "2.5.5";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TRIchx3BK+ImF+oORU922BeOnUKG8nvyOh8luLTpi5E=";
   };
-in
-flutter344.buildFlutterApplication {
-  pname = "butterfly";
-  inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  sourceRoot = "${src.name}/app";
+  sourceRoot = "${finalAttrs.src.name}/app";
 
   gitHashes = lib.importJSON ./git-hashes.json;
 
@@ -37,7 +34,7 @@ flutter344.buildFlutterApplication {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit src;
+          inherit (finalAttrs) src;
           strictDeps = true;
           __structuredAttrs = true;
           nativeBuildInputs = [ yq-go ];
@@ -91,4 +88,4 @@ flutter344.buildFlutterApplication {
       "x86_64-linux"
     ];
   };
-}
+})
