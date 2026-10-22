From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awk-language-server: prune deps before installing
Date: Thu, 22 Oct 2026 02:05:12 +0000
Message-ID: <577157.patch.ca95a6a33cc9@nixpkgs.nixlore.dev>
In-Reply-To: <577157@nixpkgs.nixlore.dev>
References: <577157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577157/commits/ca95a6a33cc94829d20bd104ca12b29c02255b3b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~130mb of space
---
 pkgs/by-name/aw/awk-language-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/aw/awk-language-server/package.nix b/pkgs/by-name/aw/awk-language-server/package.nix
index d0c861ef3ade..f8ad98f71623 100644
--- a/pkgs/by-name/aw/awk-language-server/package.nix
+++ b/pkgs/by-name/aw/awk-language-server/package.nix
@@ -5,6 +5,7 @@
   jq,
   fetchYarnDeps,
 
+  yarn,
   yarnConfigHook,
   yarnBuildHook,
   npmHooks,
@@ -47,9 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     yarnBuildHook
     npmHooks.npmInstallHook
     nodejs
+    yarn
   ];
 
   yarnBuildScript = "build:server";
+
+  # Prune deps before install to save space
+  preInstall = ''
+    yarn install --offline --frozen-lockfile --force --production=true --ignore-scripts
+  '';
   dontNpmPrune = true;
 
   meta = {
