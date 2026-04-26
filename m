From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] coqPackages.bignums: add version guard
Date: Sun, 26 Apr 2026 10:56:45 +0000
Message-ID: <513668.patch.35a8068223d5@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/35a8068223d5c5edc58ad91503a12efb42f429ad
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/bignums/default.nix           | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
index 533319ff9ec2..c6ed685842e9 100644
--- a/pkgs/development/coq-modules/bignums/default.nix
+++ b/pkgs/development/coq-modules/bignums/default.nix
@@ -52,9 +52,35 @@ let
       license = lib.licenses.lgpl2;
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? bignums
+    else
+      lib.elem version [
+        "9.0.0+coq8.20"
+        "9.0.0+coq8.19"
+        "9.0.0+coq8.18"
+        "9.0.0+coq8.17"
+        "9.0.0+coq8.16"
+        "9.0.0+coq8.15"
+        "9.0.0+coq8.14"
+        "9.0.0+coq8.13"
+        "8.17.0"
+        "8.16.0"
+        "8.15.0"
+        "8.14.0"
+        "8.13.0"
+        "8.12.0"
+        "8.11.0"
+        "8.10.0"
+        "8.9.0"
+        "8.8.0"
+        "8.7.0"
+        "8.6.0"
+      ];
 in
 # this is just a wrapper for rocqPackages.bignums for Rocq >= 9.0
-if coq.rocqPackages ? bignums then
+if useRocqPackages then
   coq.rocqPackages.bignums.override {
     inherit version stdlib;
     inherit (coq.rocqPackages) rocq-core;
