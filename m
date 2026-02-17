From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: prevent emitting warnings when including an extension that is enabled by default
Date: Tue, 17 Feb 2026 13:30:56 +0000
Message-ID: <491395.patch.3a268dbb079a@nixpkgs.nixlore.dev>
In-Reply-To: <491395@nixpkgs.nixlore.dev>
References: <491395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491395/commits/3a268dbb079ac0902bc632635d97503bbf06454d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 15 +++++++++------
 pkgs/top-level/php-packages.nix               |  7 ++++---
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index d1891d56fabf..1d8a38dc4ce2 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -116,7 +116,7 @@ let
               let
                 deps = lib.concatMap (ext: (ext.internalDeps or [ ]) ++ (ext.peclDeps or [ ])) extensions;
               in
-              if !(deps == [ ]) then deps ++ (getDepsRecursively deps) else deps;
+              if deps == [ ] then [ ] else (deps ++ (getDepsRecursively deps));
 
             # Generate extension load configuration snippets from the
             # extension parameter. This is an attrset suitable for use
@@ -139,11 +139,14 @@ let
               ) (enabledExtensions ++ (getDepsRecursively enabledExtensions))
             );
 
-            extNames = map getExtName enabledExtensions;
-            extraInit = writeText "php-extra-init-${version}.ini" ''
-              ${lib.concatStringsSep "\n" (lib.textClosureList extensionTexts extNames)}
-              ${extraConfig}
-            '';
+            extraInit =
+              let
+                extNames = map getExtName (builtins.filter (ext: (ext.configureFlags != [ ])) enabledExtensions);
+              in
+              writeText "php-extra-init-${version}.ini" ''
+                ${lib.concatStringsSep "\n" (lib.textClosureList extensionTexts extNames)}
+                ${extraConfig}
+              '';
 
             phpWithExtensions = symlinkJoin {
               pname = "php-with-extensions";
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 9f6229359de5..b36d883251b6 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -730,9 +730,10 @@ lib.makeScope pkgs.newScope (
             {
               name = "xml";
               buildInputs = [ libxml2 ];
-              configureFlags = [
-                "--enable-xml"
-              ];
+              # Set this to an empty list because this extension is enabled by
+              # default. Also, there's no need to add the `xml.so` in the final
+              # PHP ini or else it will emit a warning at each php call.
+              configureFlags = [ ];
               doCheck = false;
             }
             {
