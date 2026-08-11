From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] jetbrains.*: move jetbrains team assignment to individual IDEs
Date: Tue, 11 Aug 2026 06:53:54 +0000
Message-ID: <551369.patch.44bb07897ca8@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/44bb07897ca8a651aedaff5c8026ca926c9b332e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the packages are in by-name and the builder is "public" I don't
think it's desired or obvious to add the team in the builder.
---
 pkgs/applications/editors/jetbrains/builder/default.nix | 4 ----
 pkgs/by-name/cl/clion/package.nix                       | 1 +
 pkgs/by-name/da/datagrip/package.nix                    | 1 +
 pkgs/by-name/da/dataspell/package.nix                   | 1 +
 pkgs/by-name/go/goland/package.nix                      | 1 +
 pkgs/by-name/id/idea-oss/package.nix                    | 1 +
 pkgs/by-name/id/idea/package.nix                        | 1 +
 pkgs/by-name/je/jetbrains-gateway/package.nix           | 1 +
 pkgs/by-name/je/jetbrains-mps/package.nix               | 1 +
 pkgs/by-name/ph/phpstorm/package.nix                    | 1 +
 pkgs/by-name/py/pycharm-oss/package.nix                 | 1 +
 pkgs/by-name/py/pycharm/package.nix                     | 1 +
 pkgs/by-name/ri/rider/package.nix                       | 1 +
 pkgs/by-name/ru/ruby-mine/package.nix                   | 1 +
 pkgs/by-name/ru/rust-rover/package.nix                  | 1 +
 pkgs/by-name/we/webstorm/package.nix                    | 1 +
 16 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index b6af82a518f5..f9af1e8268a4 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -58,9 +58,5 @@ lib.extendMkDerivation {
           plugins = callPackage ../plugins/tests.nix { ide = finalAttrs.finalPackage; };
         };
       };
-
-      meta = meta // {
-        teams = [ lib.teams.jetbrains ];
-      };
     };
 }
diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 8212c8539a66..9ccd2782b271 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -76,6 +76,7 @@ in
       mic92
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/da/datagrip/package.nix b/pkgs/by-name/da/datagrip/package.nix
index 881265b14464..36664691632f 100644
--- a/pkgs/by-name/da/datagrip/package.nix
+++ b/pkgs/by-name/da/datagrip/package.nix
@@ -52,6 +52,7 @@ jetbrains.mkJetBrainsProduct {
       It allows you to quickly migrate and refactor relational databases, construct efficient, statically checked SQL queries and much more.
     '';
     maintainers = [ ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/da/dataspell/package.nix b/pkgs/by-name/da/dataspell/package.nix
index 2bb368857c2a..148b9f88d04e 100644
--- a/pkgs/by-name/da/dataspell/package.nix
+++ b/pkgs/by-name/da/dataspell/package.nix
@@ -64,6 +64,7 @@ jetbrains.mkJetBrainsProduct {
       Mainly it integrates Jupyter notebooks in the IntelliJ platform.
     '';
     maintainers = with lib.maintainers; [ leona ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/go/goland/package.nix b/pkgs/by-name/go/goland/package.nix
index f1e7a1ffb1c7..7c99484986dc 100644
--- a/pkgs/by-name/go/goland/package.nix
+++ b/pkgs/by-name/go/goland/package.nix
@@ -60,6 +60,7 @@ in
       The IDE extends the IntelliJ platform with the coding assistance and tool integrations specific for the Go language.
     '';
     maintainers = with lib.maintainers; [ tymscar ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/id/idea-oss/package.nix b/pkgs/by-name/id/idea-oss/package.nix
index ffe03bc14555..493b2113de5d 100644
--- a/pkgs/by-name/id/idea-oss/package.nix
+++ b/pkgs/by-name/id/idea-oss/package.nix
@@ -70,6 +70,7 @@ jetbrains.mkJetBrainsProduct {
       gytis-ivaskevicius
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     knownVulnerabilities = [
diff --git a/pkgs/by-name/id/idea/package.nix b/pkgs/by-name/id/idea/package.nix
index d8442a6d067b..b263e8876425 100644
--- a/pkgs/by-name/id/idea/package.nix
+++ b/pkgs/by-name/id/idea/package.nix
@@ -70,6 +70,7 @@ jetbrains.mkJetBrainsProduct {
       gytis-ivaskevicius
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/je/jetbrains-gateway/package.nix b/pkgs/by-name/je/jetbrains-gateway/package.nix
index e7619d983da5..b810ebbf5fb4 100644
--- a/pkgs/by-name/je/jetbrains-gateway/package.nix
+++ b/pkgs/by-name/je/jetbrains-gateway/package.nix
@@ -54,6 +54,7 @@ jetbrains.mkJetBrainsProduct {
     description = "Remote development for JetBrains products";
     longDescription = "JetBrains Gateway is a lightweight launcher that connects a remote server with your local machine and opens your project in JetBrains Client.";
     maintainers = [ ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/je/jetbrains-mps/package.nix b/pkgs/by-name/je/jetbrains-mps/package.nix
index 3e6c40a5c2c3..6d26749fe44e 100644
--- a/pkgs/by-name/je/jetbrains-mps/package.nix
+++ b/pkgs/by-name/je/jetbrains-mps/package.nix
@@ -49,6 +49,7 @@ jetbrains.mkJetBrainsProduct {
     description = "IDE for building domain-specific languages from JetBrains";
     longDescription = "A metaprogramming system which uses projectional editing which allows users to overcome the limits of language parsers, and build DSL editors, such as ones with tables and diagrams.";
     maintainers = [ ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/ph/phpstorm/package.nix b/pkgs/by-name/ph/phpstorm/package.nix
index 5f75632475a2..4ab605ec49bf 100644
--- a/pkgs/by-name/ph/phpstorm/package.nix
+++ b/pkgs/by-name/ph/phpstorm/package.nix
@@ -53,6 +53,7 @@ jetbrains.mkJetBrainsProduct {
     description = "PHP IDE from JetBrains";
     longDescription = "PhpStorm provides an editor for PHP, HTML and JavaScript with on-the-fly code analysis, error prevention and automated refactorings for PHP and JavaScript code.";
     maintainers = with lib.maintainers; [ tymscar ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/py/pycharm-oss/package.nix b/pkgs/by-name/py/pycharm-oss/package.nix
index 331dfc6ef5e2..7a61ebf01f72 100644
--- a/pkgs/by-name/py/pycharm-oss/package.nix
+++ b/pkgs/by-name/py/pycharm-oss/package.nix
@@ -63,6 +63,7 @@ in
     maintainers = with lib.maintainers; [
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     knownVulnerabilities = [
diff --git a/pkgs/by-name/py/pycharm/package.nix b/pkgs/by-name/py/pycharm/package.nix
index 5a3bc36c4453..7fcc195e6b40 100644
--- a/pkgs/by-name/py/pycharm/package.nix
+++ b/pkgs/by-name/py/pycharm/package.nix
@@ -87,6 +87,7 @@ in
     maintainers = with lib.maintainers; [
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 54f6d13a08d7..7433b2d221ce 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -88,6 +88,7 @@ in
       This lets you develop a wide array of applications including .NET desktop apps, services and libraries, Unity games, ASP.NET and ASP.NET Core web applications.
     '';
     maintainers = with lib.maintainers; [ raphaelr ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/ru/ruby-mine/package.nix b/pkgs/by-name/ru/ruby-mine/package.nix
index 21c737cd3316..7e9e8ee49c28 100644
--- a/pkgs/by-name/ru/ruby-mine/package.nix
+++ b/pkgs/by-name/ru/ruby-mine/package.nix
@@ -53,6 +53,7 @@ jetbrains.mkJetBrainsProduct {
     description = "Ruby IDE from JetBrains";
     longDescription = "Ruby IDE from JetBrains";
     maintainers = with lib.maintainers; [ tymscar ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
index 77e81c1f9732..a0daf5f9b7ff 100644
--- a/pkgs/by-name/ru/rust-rover/package.nix
+++ b/pkgs/by-name/ru/rust-rover/package.nix
@@ -68,6 +68,7 @@ jetbrains.mkJetBrainsProduct {
     description = "Rust IDE from JetBrains";
     longDescription = "Rust IDE from JetBrains";
     maintainers = [ ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix
index 727ed7e456ff..822ec33b9773 100644
--- a/pkgs/by-name/we/webstorm/package.nix
+++ b/pkgs/by-name/we/webstorm/package.nix
@@ -56,6 +56,7 @@ jetbrains.mkJetBrainsProduct {
       abaldeau
       tymscar
     ];
+    teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
       if stdenv.hostPlatform.isDarwin then
