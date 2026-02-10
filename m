From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchsvn: add path and tag parameters
Date: Tue, 10 Feb 2026 19:26:27 +0000
Message-ID: <489173.patch.111b20482aad@nixpkgs.nixlore.dev>
In-Reply-To: <489173@nixpkgs.nixlore.dev>
References: <489173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489173/commits/111b20482aad84f5efbc1a3433bf95a5be5f132d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds cleaner API for specifying SVN repository paths:

- `path`: subdirectory within the repo (e.g., "trunk", "branches/foo")
- `tag`: shorthand for "tags/${tag}"

These are mutually exclusive.
---
 pkgs/build-support/fetchsvn/default.nix | 71 ++++++++++++++++++-------
 1 file changed, 51 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 6f07626f69c1..7dc52800e652 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -10,8 +10,13 @@
 }:
 
 let
-  repoToName =
-    url: rev:
+  # Derive a base derivation name from a SVN URL. Examples:
+  #   svn://h/repo/trunk          -> repo
+  #   svn://h/repo/branches/foo   -> repo-foo
+  #   svn://h/repo/tags/v1.0      -> repo-v1.0
+  #   svn://h/repo                -> repo
+  repoBaseName =
+    url:
     let
       inherit (lib)
         removeSuffix
@@ -22,28 +27,28 @@ let
         elemAt
         ;
       base = removeSuffix "/" (last (splitString ":" url));
-      path = reverseList (splitString "/" base);
-      repoName =
-        # ../repo/trunk -> repo
-        if head path == "trunk" then
-          elemAt path 1
-        # ../repo/branches/branch -> repo-branch
-        else if elemAt path 1 == "branches" then
-          "${elemAt path 2}-${head path}"
-        # ../repo/tags/tag -> repo-tag
-        else if elemAt path 1 == "tags" then
-          "${elemAt path 2}-${head path}"
-        # ../repo (no trunk) -> repo
-        else
-          head path;
+      pathParts = reverseList (splitString "/" base);
     in
-    "${repoName}-r${toString rev}";
+    if head pathParts == "trunk" then
+      elemAt pathParts 1
+    else if elemAt pathParts 1 == "branches" then
+      "${elemAt pathParts 2}-${head pathParts}"
+    else if elemAt pathParts 1 == "tags" then
+      "${elemAt pathParts 2}-${head pathParts}"
+    else
+      head pathParts;
 in
 
 {
   url,
+  # Subdirectory path within the repository (e.g., "trunk", "branches/foo").
+  # Ignored if `tag` is set.
+  path ? "",
+  # Tag name to fetch. Sets path to "tags/${tag}".
+  # Mutually exclusive with `path`.
+  tag ? null,
   rev ? "HEAD",
-  name ? repoToName url rev,
+  name ? null,
   sha256 ? "",
   hash ? "",
   ignoreExternals ? false,
@@ -51,13 +56,38 @@ in
   preferLocalBuild ? true,
 }:
 
+assert tag == null || path == "" || throw "fetchsvn: `tag` and `path` are mutually exclusive";
+
 assert sshSupport -> openssh != null;
 
+let
+  # The final URL: appends `/tags/${tag}` if `tag` is set, otherwise
+  # `/${path}` when `path` is non-empty, otherwise the url unchanged.
+  fullURL =
+    let
+      baseUrl = lib.removeSuffix "/" url;
+    in
+    if tag != null then
+      "${baseUrl}/tags/${tag}"
+    else if path != "" then
+      "${baseUrl}/${path}"
+    else
+      url;
+in
+
 if hash != "" && sha256 != "" then
   throw "Only one of sha256 or hash can be set"
 else
   stdenvNoCC.mkDerivation {
-    inherit name;
+    # When `tag` pins the snapshot, omit the `-r${rev}` suffix — the tag
+    # already uniquely identifies the build, so `repo-v1.0-rHEAD` would be noise.
+    name =
+      if name != null then
+        name
+      else if tag != null then
+        repoBaseName fullURL
+      else
+        "${repoBaseName fullURL}-r${toString rev}";
     builder = ./builder.sh;
     nativeBuildInputs = [
       cacert
@@ -78,8 +108,9 @@ else
       else
         lib.fakeSha256;
 
+    url = fullURL;
+
     inherit
-      url
       rev
       ignoreExternals
       ignoreKeywords
