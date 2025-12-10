From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] fetchgit: support specifying both rev and tags for unstable version git-describe
Date: Wed, 10 Dec 2025 18:53:58 +0000
Message-ID: <469678.patch.e0d1ed1d309a@nixpkgs.nixlore.dev>
In-Reply-To: <469678@nixpkgs.nixlore.dev>
References: <469678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469678/commits/e0d1ed1d309a654651d41810036f7f08f81873ad
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 21 ++++++++++++++++-----
 pkgs/build-support/fetchgit/tests.nix   | 12 ++++++++++++
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index d84ecbcec4f9..d55068401058 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -26,12 +26,10 @@ let
       rev ? null,
       tag ? null,
     }:
-    if tag != null && rev != null then
-      throw "fetchgit requires one of either `rev` or `tag` to be provided (not both)."
+    if rev != null then
+      rev
     else if tag != null then
       "refs/tags/${tag}"
-    else if rev != null then
-      rev
     else
       # FIXME fetching HEAD if no rev or tag is provided is problematic at best
       "HEAD";
@@ -184,7 +182,20 @@ lib.makeOverridable (
             rootDir
             gitConfigFile
             ;
-          fetchTags = if fetchTags == false then { } else fetchTags;
+          fetchTags =
+            let
+              addAdditionalTag = finalAttrs.revCustom != null && finalAttrs.tag != null;
+              additionalTags = [ finalAttrs.tag ];
+            in
+            if lib.isAttrs fetchTags then
+              fetchTags
+              // {
+                ${if addAdditionalTag then "" else null} = fetchTags."" or [ ] ++ additionalTags;
+              }
+            else if fetchTags == false then
+              { ${if addAdditionalTag then "" else null} = additionalTags; }
+            else
+              fetchTags;
           fetchTagFlags =
             if lib.isAttrs finalAttrs.fetchTags then
               lib.concatLists (
diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 46a1e8173bdf..9380f74543a9 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -44,6 +44,18 @@
     '';
   };
 
+  describe-tag-unstable-version = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "describe-tag-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+    # for `git describe`
+    tag = "2.3.15";
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+    postCheckout = ''
+      { git -C "$out" describe || echo "git describe failed"; } | tee describe-output.txt
+    '';
+  };
+
   sparseCheckout = testers.invalidateFetcherByDrvHash fetchgit {
     name = "sparse-checkout-nix-source";
     url = "https://github.com/NixOS/nix";
