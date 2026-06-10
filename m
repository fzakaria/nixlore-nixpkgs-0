From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.libconfig: use structuredAttrs instead of passAsFile
Date: Wed, 10 Jun 2026 13:22:32 +0000
Message-ID: <530357.patch.ed9cec9d257d@nixpkgs.nixlore.dev>
In-Reply-To: <530357@nixpkgs.nixlore.dev>
References: <530357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530357/commits/ed9cec9d257d2a626c1fe9d0e37406b2cd292bb1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use finalAttrs pattern instead of rec.

Tested via `nix-build -A tests.pkgs-lib.libconfig`
---
 pkgs/pkgs-lib/formats/libconfig/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
index ab0cb6afd12d..e5d572cd7b18 100644
--- a/pkgs/pkgs-lib/formats/libconfig/default.nix
+++ b/pkgs/pkgs-lib/formats/libconfig/default.nix
@@ -86,20 +86,19 @@ in
               libconfig-validator,
               writeText,
             }:
-            stdenvNoCC.mkDerivation rec {
+            stdenvNoCC.mkDerivation (finalAttrs: {
               inherit name;
 
               dontUnpack = true;
               preferLocalBuild = true;
 
               json = builtins.toJSON value;
-              passAsFile = [ "json" ];
 
               strictDeps = true;
               nativeBuildInputs = [ libconfig-generator ];
               buildPhase = ''
                 runHook preBuild
-                libconfig-generator < $jsonPath > output.cfg
+                printf "%s" "$json" | libconfig-generator > output.cfg
                 runHook postBuild
               '';
 
@@ -117,8 +116,10 @@ in
                 runHook postInstall
               '';
 
-              passthru.json = writeText "${name}.json" json;
-            }
+              __structuredAttrs = true;
+
+              passthru.json = writeText "${finalAttrs.name}.json" finalAttrs.json;
+            })
           )
           {
             libconfig-generator = generator;
