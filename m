From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/programs/fish: use `runCommandLocal` consistently
Date: Sat, 22 Nov 2025 18:31:32 +0000
Message-ID: <464063.patch.deecb455feb3@nixpkgs.nixlore.dev>
In-Reply-To: <464063@nixpkgs.nixlore.dev>
References: <464063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464063/commits/deecb455feb32d3e19eaa8723d55bd88cf55bfc3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index e641167099be..b6d523d52f57 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -30,7 +30,7 @@ let
   # See https://github.com/fish-shell/fish-shell/issues/12079
   indentFishFile =
     name: text:
-    pkgs.runCommand name {
+    pkgs.runCommandLocal name {
       nativeBuildInputs = [ cfg.package ];
       inherit text;
       passAsFile = [ "text" ];
@@ -49,8 +49,7 @@ let
 
   babelfishTranslate =
     path: name:
-    pkgs.runCommand "${name}.fish" {
-      preferLocalBuild = true;
+    pkgs.runCommandLocal "${name}.fish" {
       nativeBuildInputs = [ pkgs.babelfish ];
     } "babelfish < ${path} > $out;";
 
@@ -275,7 +274,7 @@ in
             };
             generateCompletions =
               package:
-              pkgs.runCommand
+              pkgs.runCommandLocal
                 (
                   with lib.strings;
                   let
@@ -287,7 +286,6 @@ in
                 (
                   {
                     inherit package;
-                    preferLocalBuild = true;
                   }
                   // lib.optionalAttrs (package ? meta.priority) { meta.priority = package.meta.priority; }
                 )
