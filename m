From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tests.fetchgit: add currently-passing deepClone tests
Date: Sun, 06 Dec 2026 17:47:42 +0000
Message-ID: <598390.patch.6a46d8ab2a92@nixpkgs.nixlore.dev>
In-Reply-To: <598390@nixpkgs.nixlore.dev>
References: <598390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598390/commits/6a46d8ab2a92f6f09e86b7cd3db147da5e99049d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6027c23edd3d7665c91964c7acb1b79cc63cd75e)
---
 pkgs/build-support/fetchgit/tests.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
index 0fd72d3e995d..a4dbe6653b02 100644
--- a/pkgs/build-support/fetchgit/tests.nix
+++ b/pkgs/build-support/fetchgit/tests.nix
@@ -57,6 +57,61 @@
     '';
   };
 
+  simple-deep = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "simple-deep-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+    deepClone = true;
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+    postFetch = ''
+      rm -r $out/.git
+    '';
+  };
+
+  simple-deep-nogit = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "simple-deep-nogit-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+    deepClone = true;
+    leaveDotGit = false;
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+  };
+
+  parent-rev = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "parent-rev-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+    deepClone = true;
+    postFetch = ''
+      { git -C "$out" rev-parse HEAD~1 || echo "git rev-parse HEAD~1 failed"; } | tee "$out"/parent_commit.txt
+      rm -r $out/.git
+    '';
+    hash = "sha256-HG33g/bst24lBkm2VPtO0y3OloCU/4N60Ufi5DISjD4=";
+  };
+
+  parent-rev-nogit = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "parent-rev-nogit-nix-source";
+    url = "https://github.com/NixOS/nix";
+    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
+    deepClone = true;
+    leaveDotGit = false;
+    postCheckout = ''
+      { git -C "$out" rev-parse HEAD~1 || echo "git rev-parse HEAD~1 failed"; } | tee "$out"/parent_commit.txt
+    '';
+    hash = "sha256-HG33g/bst24lBkm2VPtO0y3OloCU/4N60Ufi5DISjD4=";
+  };
+
+  simple-deep-tag = testers.invalidateFetcherByDrvHash fetchgit {
+    name = "simple-tag-nix-source";
+    url = "https://github.com/NixOS/nix";
+    tag = "2.3.15";
+    deepClone = true;
+    postFetch = ''
+      rm -r "$out"/.git
+    '';
+    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+  };
+
   sparseCheckout = testers.invalidateFetcherByDrvHash fetchgit {
     name = "sparse-checkout-nix-source";
     url = "https://github.com/NixOS/nix";
