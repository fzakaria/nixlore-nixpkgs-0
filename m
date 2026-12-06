From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: allow fetchTags without leaveDotGit
Date: Sun, 06 Dec 2026 15:05:38 +0000
Message-ID: <598336.patch.3df92fceb233@nixpkgs.nixlore.dev>
In-Reply-To: <598336@nixpkgs.nixlore.dev>
References: <598336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598336/commits/3df92fceb233b1f0c8e6f7b8c158aff57379f8d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the fetchTags argument was added to fetchgit in 124703168968
(pkgs/build-support/fetchgit: add fetchTags parameter, 2025-05-27)
/ #411561, there was no easy way to actually use the tags it would fetch
unless leaveDotGit was true.

That changed with the addition of the postCheckout hook in fc295b1e286c
(fetchgit: take postCheckout to allow collecting revision without
leaving .git, 2025-11-27) / #465497.  The postCheckout hook can make use
of the tags before the .git directory is removed.

To allow this, remove the assertion that prevents using fetchTags
without having leaveDotGit be true.

(cherry picked from commit b382f928081cd7ef98f67d3a1006a736c70fc650)
---
 pkgs/build-support/fetchgit/default.nix |  1 -
 pkgs/build-support/fetchgit/tests.nix   | 12 ++++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index edcf2d476ebb..f6f3bb8736d8 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -200,7 +200,6 @@ lib.makeOverridable (
             ;
           leaveDotGit =
             if leaveDotGit != null then
-              assert fetchTags -> leaveDotGit;
               assert rootDir != "" -> !leaveDotGit;
               leaveDotGit
             else
diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 25bb55ed53bf..0fd72d3e995d 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -45,6 +45,18 @@
     '';
   };
 
+  describe-tag-from-rev = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "describe-tag-from-rev-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "23568ee4493aca1beac0c61dd83536d0a53f3012";
+    fetchTags = true;
+    leaveDotGit = false;
+    hash = "sha256-y7l+46lVP2pzJwGON5qEV0EoxWofRoWAym5q9VXvpc8="; # Should be identical to describe-tag
+    postCheckout = ''
+      { git -C "$out" describe || echo "git describe failed"; } | tee "$out"/describe-output.txt
+    '';
+  };
+
   sparseCheckout = testers.invalidateFetcherByDrvHash fetchgit {
     name = "sparse-checkout-nix-source";
     url = "https://github.com/NixOS/nix";
