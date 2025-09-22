From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/75] maven: lib.flatten map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:34 +0000
Message-ID: <445357.patch.cb668af4b12a@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/cb668af4b12ad4cfc4d0daa9e9163702266ee8e4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven.nix | 84 +++++++++++++--------------
 1 file changed, 41 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ma/maven/build-maven.nix b/pkgs/by-name/ma/maven/build-maven.nix
index 4dbe24c5e8b0..4ab78440212d 100644
--- a/pkgs/by-name/ma/maven/build-maven.nix
+++ b/pkgs/by-name/ma/maven/build-maven.nix
@@ -25,54 +25,52 @@ infoFile:
 let
   info = lib.importJSON infoFile;
 
-  dependencies = lib.flatten (
-    map (
-      dep:
-      let
-        inherit (dep)
-          sha1
-          groupId
-          artifactId
-          version
-          metadata
-          repository-id
-          ;
-        versionDir = dep.unresolved-version or version;
-        authenticated = dep.authenticated or false;
-        url = dep.url or "";
+  dependencies = lib.concatMap (
+    dep:
+    let
+      inherit (dep)
+        sha1
+        groupId
+        artifactId
+        version
+        metadata
+        repository-id
+        ;
+      versionDir = dep.unresolved-version or version;
+      authenticated = dep.authenticated or false;
+      url = dep.url or "";
 
-        fetch =
-          if (url != "") then
-            ((if authenticated then requireFile else fetchurl) {
-              inherit url sha1;
-            })
-          else
-            "";
+      fetch =
+        if (url != "") then
+          ((if authenticated then requireFile else fetchurl) {
+            inherit url sha1;
+          })
+        else
+          "";
 
-        fetchMetadata = (if authenticated then requireFile else fetchurl) {
-          inherit (metadata) url sha1;
-        };
+      fetchMetadata = (if authenticated then requireFile else fetchurl) {
+        inherit (metadata) url sha1;
+      };
 
-        layout = "${builtins.replaceStrings [ "." ] [ "/" ] groupId}/${artifactId}/${versionDir}";
-      in
-      lib.optional (url != "") {
-        layout = "${layout}/${fetch.name}";
+      layout = "${builtins.replaceStrings [ "." ] [ "/" ] groupId}/${artifactId}/${versionDir}";
+    in
+    lib.optional (url != "") {
+      layout = "${layout}/${fetch.name}";
+      drv = fetch;
+    }
+    ++ lib.optionals (dep ? metadata) (
+      [
+        {
+          layout = "${layout}/maven-metadata-${repository-id}.xml";
+          drv = fetchMetadata;
+        }
+      ]
+      ++ lib.optional (fetch != "") {
+        layout = "${layout}/${builtins.replaceStrings [ version ] [ dep.unresolved-version ] fetch.name}";
         drv = fetch;
       }
-      ++ lib.optionals (dep ? metadata) (
-        [
-          {
-            layout = "${layout}/maven-metadata-${repository-id}.xml";
-            drv = fetchMetadata;
-          }
-        ]
-        ++ lib.optional (fetch != "") {
-          layout = "${layout}/${builtins.replaceStrings [ version ] [ dep.unresolved-version ] fetch.name}";
-          drv = fetch;
-        }
-      )
-    ) info.dependencies
-  );
+    )
+  ) info.dependencies;
 
   repo = linkFarm "maven-repository" (
     lib.forEach dependencies (dependency: {
