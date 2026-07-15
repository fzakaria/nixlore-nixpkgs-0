From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust/import-cargo-lock: move some logic to higher scope
Date: Wed, 15 Jul 2026 01:49:06 +0000
Message-ID: <542030.patch.ec85d0850204@nixpkgs.nixlore.dev>
In-Reply-To: <542030@nixpkgs.nixlore.dev>
References: <542030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542030/commits/ec85d08502046548ea0a2d41577f46e4609e1706
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 79 ++++++++++---------
 1 file changed, 40 insertions(+), 39 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 703ab54fdeb3..3fd728fbbe9d 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -26,6 +26,46 @@ let
     readFile
     removePrefix
     ;
+
+  # Parse a git source into different components.
+  parseGit =
+    src:
+    let
+      parts = match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
+      type = elemAt parts 2; # rev, tag or branch
+      value = elemAt parts 3;
+    in
+    if parts == null then
+      null
+    else
+      {
+        url = elemAt parts 0;
+        sha = elemAt parts 4;
+      }
+      // optionalAttrs (type != null) { inherit type value; };
+
+  nameGitSha =
+    pkg:
+    let
+      gitParts = parseGit pkg.source;
+    in
+    {
+      name = "${pkg.name}-${pkg.version}";
+      value = gitParts.sha;
+    };
+
+  # Replaces values inherited by workspace members.
+  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values" {
+    libraries = with python3Packages; [
+      tomli
+      tomli-w
+    ];
+    flakeIgnore = [
+      "E501"
+      "W503"
+    ];
+  } (readFile ./replace-workspace-values.py);
+
 in
 {
   # Cargo lock file
@@ -55,23 +95,6 @@ in
 assert (lockFile == null) != (lockFileContents == null);
 
 let
-  # Parse a git source into different components.
-  parseGit =
-    src:
-    let
-      parts = match ''git\+([^?]+)(\?(rev|tag|branch)=(.*))?#(.*)'' src;
-      type = elemAt parts 2; # rev, tag or branch
-      value = elemAt parts 3;
-    in
-    if parts == null then
-      null
-    else
-      {
-        url = elemAt parts 0;
-        sha = elemAt parts 4;
-      }
-      // optionalAttrs (type != null) { inherit type value; };
-
   # shadows args.lockFileContents
   lockFileContents = if lockFile != null then readFile lockFile else args.lockFileContents;
 
@@ -98,16 +121,6 @@ let
   # Map package name + version to git commit SHA for packages with a git source.
   namesGitShas = listToAttrs (map nameGitSha (filter (pkg: hasPrefix "git+" pkg.source) depPackages));
 
-  nameGitSha =
-    pkg:
-    let
-      gitParts = parseGit pkg.source;
-    in
-    {
-      name = "${pkg.name}-${pkg.version}";
-      value = gitParts.sha;
-    };
-
   # Convert the attrset provided through the `outputHashes` argument to a
   # a mapping from git commit SHA -> output hash.
   #
@@ -155,18 +168,6 @@ let
   }
   // extraRegistries;
 
-  # Replaces values inherited by workspace members.
-  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values" {
-    libraries = with python3Packages; [
-      tomli
-      tomli-w
-    ];
-    flakeIgnore = [
-      "E501"
-      "W503"
-    ];
-  } (readFile ./replace-workspace-values.py);
-
   # Fetch and unpack a crate.
   mkCrate =
     pkg:
