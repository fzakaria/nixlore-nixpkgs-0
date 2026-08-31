From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] httptoolkit-server: 1.26.1 -> 1.27.1
Date: Mon, 31 Aug 2026 20:12:05 +0000
Message-ID: <558526.patch.ed31217c27d0@nixpkgs.nixlore.dev>
In-Reply-To: <558526@nixpkgs.nixlore.dev>
References: <558526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558526/commits/ed31217c27d0c32bd6dd272779705cfc90381e60
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httptoolkit-server/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit-server/package.nix b/pkgs/by-name/ht/httptoolkit-server/package.nix
index 9aa19b960d09..515e2fe10aea 100644
--- a/pkgs/by-name/ht/httptoolkit-server/package.nix
+++ b/pkgs/by-name/ht/httptoolkit-server/package.nix
@@ -21,13 +21,13 @@ let
 
   # update together with httptoolkit
   # nixpkgs-update: no auto update
-  version = "1.26.1";
+  version = "1.27.1";
 
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-server";
     tag = "v${version}";
-    hash = "sha256-pCEz5bgpzEjGeBoOp3fb/WBW+loCzjvCckJTEwK0o7U=";
+    hash = "sha256-t7Rxh8BuzfhdBfMGMNWUV/xMtbhgw0yU9t97LbdKB9o=";
   };
 
   overridesNodeModules = buildNpmPackage' {
@@ -35,7 +35,7 @@ let
     inherit version src;
     sourceRoot = "${src.name}/overrides/js";
 
-    npmDepsHash = "sha256-B/W6kD6x10bfsuehRb9oObi+Gf3Hovm0jMNLcbuigeo=";
+    npmDepsHash = "sha256-oZcroK5zmQvvxBas9OmAXins+7+olGWwouUepprWFxk=";
 
     dontBuild = true;
 
@@ -45,6 +45,7 @@ let
     '';
   };
 
+  # Check update in package-lock.json
   nodeDatachannel = buildNpmPackage' {
     pname = "node-datachannel";
     version = "0.12.0";
@@ -105,7 +106,7 @@ buildNpmPackage' {
 
   patches = [ ./only-build-for-one-platform.patch ];
 
-  npmDepsHash = "sha256-OO1QI2KNbZo/2Bl6xC6oORVfDtBqjr2tuQmk6s70znM=";
+  npmDepsHash = "sha256-xICvMGB3RLsI0UDGPrtxkNrO1SgZqGGmfBzCQOFGJzY=";
 
   npmFlags = [ "--ignore-scripts" ];
 
