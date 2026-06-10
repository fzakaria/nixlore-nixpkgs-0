From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/hocon: use structuredAttrs instead of passAsFile
Date: Wed, 10 Jun 2026 13:17:33 +0000
Message-ID: <530354.patch.5cb5028d2d2b@nixpkgs.nixlore.dev>
In-Reply-To: <530354@nixpkgs.nixlore.dev>
References: <530354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530354/commits/5cb5028d2d2bcef828ecb4efbbd36ef268b05213
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use finalAttrs pattern.

Tested via `nix-build -A tests.pkgs-lib.hocon`
---
 pkgs/pkgs-lib/formats/hocon/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
index 4adeaa14fd7b..fbae96d54936 100644
--- a/pkgs/pkgs-lib/formats/hocon/default.nix
+++ b/pkgs/pkgs-lib/formats/hocon/default.nix
@@ -140,20 +140,19 @@ in
               hocon-validator,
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
               nativeBuildInputs = [ hocon-generator ];
               buildPhase = ''
                 runHook preBuild
-                hocon-generator < $jsonPath > output.conf
+                printf "%s" "$json" | hocon-generator > output.conf
                 runHook postBuild
               '';
 
@@ -171,8 +170,10 @@ in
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
             hocon-generator = generator;
