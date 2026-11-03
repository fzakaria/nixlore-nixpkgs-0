From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3MinimalForMeson: introduce as temporary hack
Date: Tue, 03 Nov 2026 16:16:45 +0000
Message-ID: <582736.patch.b3ee39f7611a@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/b3ee39f7611a9a353f46d87d726e6523cf281695
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/default.nix           | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 24 insertions(+)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 25c27319dc4c..afd15294dce5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -116,6 +116,29 @@
           pname = "python3-minimal";
         });
 
+    # FIXME: introduced for easier testing, but should be merged into python3Minimal
+    python3MinimalForMeson =
+      (callPackage ./cpython (
+        {
+          self = __splicedPackages.python3MinimalForMeson;
+          inherit passthruFun;
+          pythonAttr = "python3MinimalForMeson";
+          # strip down that python version as much as possible
+          withMinimalDeps = true;
+          withZlib = true;
+          allowedReferenceNames = [
+            "bashNonInteractive"
+            "zlib"
+          ];
+        }
+        // sources.python314
+      )).overrideAttrs
+        (old: {
+          # TODO(@Artturin): Add this to the main cpython expr
+          strictDeps = true;
+          pname = "python3-minimal-meson";
+        });
+
     pypy27 = callPackage ./pypy {
       self = __splicedPackages.pypy27;
       sourceVersion = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcfbdb6c238d..7016b8da89ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4362,6 +4362,7 @@ with pkgs;
     python315
     python316
     python3Minimal
+    python3MinimalForMeson
     pypy27
     pypy310
     pypy311
