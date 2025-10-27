From: "Fabian Schmitthenner" <development@schmitthenner.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: Don't filter out dependencies with `npm:` versions renaming packages
Date: Mon, 27 Oct 2025 12:45:35 +0000
Message-ID: <456192.patch.a66775ec33a5@nixpkgs.nixlore.dev>
In-Reply-To: <456192@nixpkgs.nixlore.dev>
References: <456192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456192/commits/a66775ec33a5c0d9f00a42f6236a2aa5c6472f98
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, dependencies using urls of the form `npm:<originalPackageName>@version`
were filtered out, as a package with the renamed name was not found.
After this commit, it is changed to check against the original name instead.

This fixes the failure of `nodePackages.rush` to launch.
---
 pkgs/development/node-packages/node-env.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index de1a02ab7f70..dc0098658de6 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -143,7 +143,7 @@ let
           var fs = require('fs');
           var path = require('path');
 
-          function resolveDependencyVersion(location, name) {
+          function resolveDependencyVersion(location, name, originalVersion) {
               if(location == process.env['NIX_STORE']) {
                   return null;
               } else {
@@ -152,11 +152,21 @@ let
                   if(fs.existsSync(dependencyPackageJSON)) {
                       var dependencyPackageObj = JSON.parse(fs.readFileSync(dependencyPackageJSON));
 
-                      if(dependencyPackageObj.name == name) {
-                          return dependencyPackageObj.version;
+                      var originalName = name;
+                      var npmVersion = /^npm:(.*)@[^@]+$/.exec(originalVersion);
+                      if (npmVersion != null) {
+                          originalName = npmVersion[1];
+                      }
+
+                      if(dependencyPackageObj.name == originalName) {
+                          if (npmVersion == null) {
+                              return dependencyPackageObj.version;
+                          } else {
+                              return `npm:''${originalName}@''${dependencyPackageObj.version}`;
+                          }
                       }
                   } else {
-                      return resolveDependencyVersion(path.resolve(location, ".."), name);
+                      return resolveDependencyVersion(path.resolve(location, ".."), name, originalVersion);
                   }
               }
           }
@@ -164,7 +174,7 @@ let
           function replaceDependencies(dependencies) {
               if(typeof dependencies == "object" && dependencies !== null) {
                   for(var dependency in dependencies) {
-                      var resolvedVersion = resolveDependencyVersion(process.cwd(), dependency);
+                      var resolvedVersion = resolveDependencyVersion(process.cwd(), dependency, dependencies[dependency]);
 
                       if(resolvedVersion === null) {
                           process.stderr.write("WARNING: cannot pinpoint dependency: "+dependency+", context: "+process.cwd()+"\n");
