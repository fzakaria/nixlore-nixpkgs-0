From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] envision: drop openhmd dependencies and profile
Date: Wed, 05 Nov 2025 21:23:20 +0000
Message-ID: <458945.patch.3b46a70f9396@nixpkgs.nixlore.dev>
In-Reply-To: <458945@nixpkgs.nixlore.dev>
References: <458945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458945/commits/3b46a70f9396f63dfc14ebba14be485e184674e1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openhmd has been unmaintained for years
---
 pkgs/by-name/en/envision/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 8c8ae5197fbc..546cdcf30f10 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -22,16 +22,6 @@ buildFHSEnv {
       stdenv.cc.libc
       gcc
     ])
-    ++
-      # OpenHMD dependencies
-      (
-        pkgs.openhmd.buildInputs
-        ++ pkgs.openhmd.nativeBuildInputs
-        ++ (with pkgs; [
-          meson
-        ])
-      )
-
     ++ (
       # OpenComposite dependencies
       pkgs.opencomposite.buildInputs ++ pkgs.opencomposite.nativeBuildInputs
@@ -138,7 +128,6 @@ buildFHSEnv {
       kebabToCamel = x: pascalToCamel (kebabToPascal x);
       profiles = [
         "lighthouse-default"
-        "openhmd-default"
         "simulated-default"
         "survive-default"
         "wmr-default"
