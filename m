From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] maven: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:47 +0000
Message-ID: <455788.patch.4e003e5548b9@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/4e003e5548b982586339cf901b3edd8d50fead4b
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
