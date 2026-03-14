From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval/compare: Add test for nonexistent by-name attribute
Date: Sat, 14 Mar 2026 06:14:22 +0000
Message-ID: <499760.patch.16b3779220d2@nixpkgs.nixlore.dev>
In-Reply-To: <499760@nixpkgs.nixlore.dev>
References: <499760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499760/commits/16b3779220d285d08a9a1b8c43913f99fdafd041
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/test.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/ci/eval/compare/test.nix b/ci/eval/compare/test.nix
index 409f58296530..aaaff6ec9581 100644
--- a/ci/eval/compare/test.nix
+++ b/ci/eval/compare/test.nix
@@ -138,6 +138,21 @@ let
         ];
       };
     };
+    testByNameNonExistentChanged = {
+      expr = fun {
+        pkgs = mockPkgs {
+          packages = [ ];
+        };
+        # Happens when a new package was added to pkgs/by-name
+        changedFiles = [ "pkgs/by-name/he/hello/sources.json" ];
+        affectedAttrPaths = [ ];
+      };
+      expected = {
+        packages = [ ];
+        teams = { };
+        users = { };
+      };
+    };
     testByNameReadmeChanged = {
       expr = fun {
         pkgs = mockPkgs {
