From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.pkgs-lib: expose the tests included in it
Date: Mon, 08 Dec 2025 11:03:19 +0000
Message-ID: <468941.patch.6a11d4a70b8e@nixpkgs.nixlore.dev>
In-Reply-To: <468941@nixpkgs.nixlore.dev>
References: <468941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468941/commits/6a11d4a70b8e415d0f1387963040f62574106076
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/default.nix | 14 ++++++++------
 pkgs/test/default.nix           |  2 +-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
index d7957a589c90..5b8bc99e992d 100644
--- a/pkgs/pkgs-lib/tests/default.nix
+++ b/pkgs/pkgs-lib/tests/default.nix
@@ -51,10 +51,12 @@ let
 in
 
 # It has to be a link farm for inclusion in the hydra unstable jobset.
-pkgs.linkFarm "pkgs-lib-formats-tests" (
-  mapAttrsToList (k: v: {
-    name = k;
-    path = v;
-  }) (flatten "" structured)
-)
+{
+  formats-tests = pkgs.linkFarm "pkgs-lib-formats-tests" (
+    mapAttrsToList (k: v: {
+      name = k;
+      path = v;
+    }) (flatten "" structured)
+  );
+}
 // structured
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 8864de64dc76..4c613135e977 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -219,7 +219,7 @@ in
     };
   };
 
-  pkgs-lib = recurseIntoAttrs (import ../pkgs-lib/tests { inherit pkgs; });
+  pkgs-lib = recurseIntoAttrs (callPackage ../pkgs-lib/tests { });
 
   buildFHSEnv = recurseIntoAttrs (callPackages ./buildFHSEnv { });
 
