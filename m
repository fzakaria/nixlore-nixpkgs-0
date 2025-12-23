From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.beetcamp: add `passthru.tests.beets-with-beetcamp`
Date: Tue, 23 Dec 2025 21:43:31 +0000
Message-ID: <473678.patch.757494342b22@nixpkgs.nixlore.dev>
In-Reply-To: <473678@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678/commits/757494342b22c4d57fb41aff7357f4a5ca6f7b89
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2644975474
---
 .../python-modules/beetcamp/default.nix           | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 775c96ddf7ba..1f6361274df6 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -13,6 +13,7 @@
   filelock,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  beetcamp ? null, # For `passthru.tests`.
 }:
 
 let
@@ -58,7 +59,19 @@ buildPythonPackage {
     "test_get_html"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      beets-with-beetcamp = beets.override {
+        pluginOverrides = {
+          beetcamp = {
+            enable = true;
+            propagatedBuildInputs = [ beetcamp ];
+          };
+        };
+      };
+    };
+  };
 
   meta = {
     description = "Bandcamp autotagger source for beets (http://beets.io)";
