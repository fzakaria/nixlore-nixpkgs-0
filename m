From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] balena-cli: remove unnecessary overrides
Date: Fri, 21 Aug 2026 13:42:40 +0000
Message-ID: <555068.patch.d2c377ff3a23@nixpkgs.nixlore.dev>
In-Reply-To: <555068@nixpkgs.nixlore.dev>
References: <555068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555068/commits/d2c377ff3a23b4dd1e4f74056f923467759aff07
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default Node.js version is currently 24 so the overrides do not do
anything.
---
 pkgs/by-name/ba/balena-cli/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index dc418e7384c1..ad4f1d1d93ac 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -4,7 +4,6 @@
   balena-compose-parser,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_24,
   versionCheckHook,
   node-gyp,
   python3,
@@ -12,15 +11,7 @@
   xcbuild,
 }:
 
-let
-  buildNpmPackage' = buildNpmPackage.override {
-    nodejs = nodejs_24;
-  };
-  node-gyp' = node-gyp.override {
-    nodejs = nodejs_24;
-  };
-in
-buildNpmPackage' (finalAttrs: {
+buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
   version = "25.1.6";
 
@@ -36,7 +27,7 @@ buildNpmPackage' (finalAttrs: {
   makeCacheWritable = true;
 
   nativeBuildInputs = [
-    node-gyp'
+    node-gyp
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
