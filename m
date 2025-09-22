From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel: 0.12.3 -> 0.12.9
Date: Mon, 22 Sep 2025 10:04:43 +0000
Message-ID: <445185.patch.17bc493e8889@nixpkgs.nixlore.dev>
In-Reply-To: <445185@nixpkgs.nixlore.dev>
References: <445185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445185/commits/17bc493e88899d99f28eb09b497ff91eafae4b16
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/henrygd/beszel/releases/tag/v0.12.4
https://github.com/henrygd/beszel/releases/tag/v0.12.5
https://github.com/henrygd/beszel/releases/tag/v0.12.6
https://github.com/henrygd/beszel/releases/tag/v0.12.7
https://github.com/henrygd/beszel/releases/tag/v0.12.8
https://github.com/henrygd/beszel/releases/tag/v0.12.9
---
 pkgs/by-name/be/beszel/package.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index 628592190f4d..a39e94ed71ae 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -5,15 +5,21 @@
   nix-update-script,
   buildNpmPackage,
 }:
+let
+  githubTag = "0.12.9";
+  sourceHash = "sha256-uyNY8vvagIINEVFKzoGB4oxvOIYwIg80yso8UDc1e/w=";
+  npmHash = "sha256-2zpJgkDXZoMWI6SkcfrhzozAITUR9ZUVtMbRtYKM13w=";
+  goHash = "sha256-8Sr7MYQnIfNx9hvfjCTYKQOUZIBxpGPbsR75jEB0mbk=";
+in
 buildGoModule rec {
   pname = "beszel";
-  version = "0.12.3";
+  version = githubTag;
 
   src = fetchFromGitHub {
     owner = "henrygd";
     repo = "beszel";
     tag = "v${version}";
-    hash = "sha256-rthaufUL0JX3sE2hdrcJ8J73DLK4/2wMR+uOs8GoX2A=";
+    hash = sourceHash;
   };
 
   webui = buildNpmPackage {
@@ -45,18 +51,21 @@ buildGoModule rec {
       runHook postInstall
     '';
 
-    sourceRoot = "${src.name}/beszel/site";
+    sourceRoot = "${src.name}/internal/site";
 
-    npmDepsHash = "sha256-6J1LwRzwbQyXVBHNgG7k8CQ67JZIDqYreDbgfm6B4w4=";
+    npmDepsHash = npmHash;
   };
 
-  sourceRoot = "${src.name}/beszel";
+  sourceRoot = "${src.name}";
 
-  vendorHash = "sha256-Nd2jDlq+tdGrgxU6ZNgj9awAb+G/yDqY1J15dpMcjtw=";
+  vendorHash = goHash;
+
+  # TODO remove when #441125 is merged into master
+  postPatch = ''substituteInPlace go.mod --replace "go 1.25.1" "go 1.25.0"'';
 
   preBuild = ''
-    mkdir -p site/dist
-    cp -r ${webui}/* site/dist
+    mkdir -p internal/site/dist
+    cp -r ${webui}/* internal/site/dist
   '';
 
   postInstall = ''
