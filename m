From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib.fileset: partially apply substring logic
Date: Thu, 06 Aug 2026 13:53:10 +0000
Message-ID: <549885.patch.af732abb9b2a@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885/commits/af732abb9b2ac73f22a4e7d1b0c29361506aa003
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index f93e45393dfd..931d9e9a35c6 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -536,6 +536,9 @@ rec {
         else
           "/" + concatStringsSep "/" fileset._internalBaseComponents + "/";
 
+      getBaseStringPrefix = substring 0 baseLength;
+      removeBaseStringPrefix = substring baseLength (-1);
+
       baseLength = stringLength baseString;
 
       # Check whether a list of path components under the base path exists in the tree.
@@ -584,7 +587,7 @@ rec {
           # but only on the few paths above it, so its checked first.
           # With base /foo/bar this matches /foo/bar and /foo/bar/baz
           # hasPrefix "/foo/bar/" "/foo/bar/baz/"
-          if substring 0 baseLength pathSlash == baseString then
+          if getBaseStringPrefix pathSlash == baseString then
             if stringLength pathSlash == baseLength then
               # The path is the base directory itself, which is always included
               true
@@ -596,7 +599,7 @@ rec {
               # inTree (split "/" (removePrefix "/foo/" "/foo/bar/baz"))
               # == inTree (split "/" "bar/baz")
               # == inTree [ "bar" "baz" ]
-              inTree (split "/" (substring baseLength (-1) path))
+              inTree (split "/" (removeBaseStringPrefix path))
           # Same as `hasPrefix pathSlash baseString`, but more efficient.
           # The path is a proper ancestor of the base, which needs to be included for the base to be reachable:
           # With base /foo/bar we need to include /foo:
