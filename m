From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: allow enabling individual optional features
Date: Sun, 28 Dec 2025 17:57:15 +0000
Message-ID: <474850.patch.5c3d27b65bb5@nixpkgs.nixlore.dev>
In-Reply-To: <474850@nixpkgs.nixlore.dev>
References: <474850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474850/commits/5c3d27b65bb5a33e7173f73eebf4409d7897649b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the module provides no user friendly way for turning these on.
---
 .../modules/services/web-apps/calibre-web.nix | 16 ++++-
 pkgs/by-name/ca/calibre-web/package.nix       | 61 +++++++++++--------
 2 files changed, 49 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index c28c9b456b4a..3298d4369daa 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -19,6 +19,8 @@ let
     optionalString
     types
     ;
+
+  finalPackage = cfg.package.override { features = cfg.features; };
 in
 {
   options = {
@@ -101,6 +103,18 @@ in
           '';
         };
 
+        features = mkOption {
+          type = types.listOf lib.types.str;
+          default = [ ];
+          example = [
+            "kobo"
+            "ldap"
+          ];
+          description = ''
+            List of optional features to include dependencies for. See optional-dependencies in package.
+          '';
+        };
+
         reverseProxyAuth = {
           enable = mkOption {
             type = types.bool;
@@ -134,7 +148,7 @@ in
       let
         appDb = "${dataDir}/app.db";
         gdriveDb = "${dataDir}/gdrive.db";
-        calibreWebCmd = "${cfg.package}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
+        calibreWebCmd = "${finalPackage}/bin/calibre-web -p ${appDb} -g ${gdriveDb}";
 
         settings = concatStringsSep ", " (
           [
diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index bba0eb9d865e..77e7b1158622 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   nixosTests,
   python3Packages,
+  features ? [ ],
 }:
 python3Packages.buildPythonApplication rec {
   pname = "calibre-web";
@@ -41,33 +42,39 @@ python3Packages.buildPythonApplication rec {
 
   build-system = [ python3Packages.setuptools ];
 
-  dependencies = with python3Packages; [
-    apscheduler
-    babel
-    bleach
-    chardet
-    cryptography
-    flask
-    flask-babel
-    flask-httpauth
-    flask-limiter
-    flask-principal
-    flask-wtf
-    iso-639
-    lxml
-    netifaces-plus
-    pycountry
-    pypdf
-    python-magic
-    pytz
-    regex
-    requests
-    sqlalchemy
-    tornado
-    unidecode
-    urllib3
-    wand
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      apscheduler
+      babel
+      bleach
+      chardet
+      cryptography
+      flask
+      flask-babel
+      flask-httpauth
+      flask-limiter
+      flask-principal
+      flask-wtf
+      iso-639
+      lxml
+      netifaces-plus
+      pycountry
+      pypdf
+      python-magic
+      pytz
+      regex
+      requests
+      sqlalchemy
+      tornado
+      unidecode
+      urllib3
+      wand
+    ]
+    ++ lib.pipe features [
+      (lib.map (feat: optional-dependencies."${feat}"))
+      lib.flatten
+    ];
 
   optional-dependencies = {
     comics = with python3Packages; [
