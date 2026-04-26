From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] coqPackages.mathcomp-analysis: add version guard
Date: Sun, 26 Apr 2026 10:56:49 +0000
Message-ID: <513668.patch.9c175b1c319e@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/9c175b1c319e10f1ace39df3d34a75d9b3e853bd
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/mathcomp-analysis/default.nix     | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 0df390b8a9ee..2a6dde39b6e3 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -230,17 +230,14 @@ let
       );
     in
     patched-derivation;
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? mathcomp-analysis
+    else
+      lib.versionAtLeast version "1.16.0";
 in
 # this is just a wrapper for rocqPackages.mathcomp-analysis for Rocq >= 9.0
-if
-  coq.rocqPackages ? mathcomp-analysis
-  && !(lib.elem version [
-    "1.12.0"
-    "1.13.0"
-    "1.14.0"
-    "1.15.0"
-  ])
-then
+if useRocqPackages then
   coq.rocqPackages.mathcomp-analysis.override {
     inherit version single;
     inherit
