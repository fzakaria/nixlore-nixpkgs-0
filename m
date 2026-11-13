From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] manyfold: use nodejs_24, drop rec
Date: Fri, 13 Nov 2026 13:08:39 +0000
Message-ID: <587670.patch.fc1989f2e3cb@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/fc1989f2e3cba049cbbf577d574f2b10f4feeba0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manyfold/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index b10b9cd07829..5f7e18e9f9d2 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   lib,
   libarchive,
-  nodejs_22,
+  nodejs_24,
   ruby_3_4,
   stdenvNoCC,
   writeTextDir,
@@ -15,7 +15,7 @@
 let
   yarn-berry = yarn-berry_3;
   ruby = ruby_3_4;
-  gems = bundlerEnv rec {
+  gems = bundlerEnv {
     name = "manyfold-env";
     inherit ruby;
     gemdir = ./.;
@@ -35,6 +35,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "manyfold";
   version = "0.134.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "manyfold3d";
     repo = "manyfold";
@@ -50,7 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    nodejs_22
+    nodejs_24
     gems.ruby
     yarn-berry
     yarn-berry.yarnBerryConfigHook
