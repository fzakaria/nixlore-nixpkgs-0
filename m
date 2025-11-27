From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: nodePackages.node-gyp-build -> node-gyp-build
Date: Thu, 27 Nov 2025 16:35:08 +0000
Message-ID: <465670.patch.aee17cd6f361@nixpkgs.nixlore.dev>
In-Reply-To: <465670@nixpkgs.nixlore.dev>
References: <465670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465670/commits/aee17cd6f361c073789bce6aee273dbc1f8ce456
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix    | 4 ++--
 pkgs/by-name/ma/marktext/package.nix              | 4 ++--
 pkgs/by-name/ma/matrix-appservice-irc/package.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 4f93a29d7d5b..901792fe5e31 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  nodePackages,
+  node-gyp-build,
   makeBinaryWrapper,
   nodejs,
   pnpm_10,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
   buildInputs = [
-    nodePackages.node-gyp-build
+    node-gyp-build
   ];
 
   env.PYTHON = "${python3}/bin/python";
diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 3c6035d47174..a272bb06e9b4 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -10,7 +10,7 @@
   python3,
   xorg,
   fontconfig,
-  nodePackages,
+  node-gyp-build,
   ripgrep,
   pkg-config,
   libsecret,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (ps: with ps; [ packaging ]))
     pkg-config
     nodejs
-    nodePackages.node-gyp-build
+    node-gyp-build
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     xcbuild
diff --git a/pkgs/by-name/ma/matrix-appservice-irc/package.nix b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
index 69a6be233806..52e4d4b8d854 100644
--- a/pkgs/by-name/ma/matrix-appservice-irc/package.nix
+++ b/pkgs/by-name/ma/matrix-appservice-irc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   fixup-yarn-lock,
-  nodejs,
+  node-gyp-build,
   nodejs-slim,
   matrix-sdk-crypto-nodejs,
   nixosTests,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     fixup-yarn-lock
     nodejs-slim
     yarn
-    nodejs.pkgs.node-gyp-build
+    node-gyp-build
   ];
 
   configurePhase = ''
