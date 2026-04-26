From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] coqPackages.mathcomp-finmap: add version guard
Date: Sun, 26 Apr 2026 10:56:51 +0000
Message-ID: <513668.patch.4625118a59f1@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/4625118a59f149c470de16c1f9dd6f3c5cb22f38
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp-finmap/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-finmap/default.nix b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
index 9c6b4b2bd49f..d336e621a0df 100644
--- a/pkgs/development/coq-modules/mathcomp-finmap/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
@@ -68,9 +68,14 @@ let
       license = lib.licenses.cecill-b;
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? mathcomp-finmap
+    else
+      lib.versionAtLeast version "2.2.2";
 in
 # this is just a wrapper for rocqPackages.mathcomp-finmap for Rocq >= 9.0
-if coq.rocqPackages ? mathcomp-finmap then
+if useRocqPackages then
   coq.rocqPackages.mathcomp-finmap.override {
     inherit version mathcomp-boot;
     inherit (coq.rocqPackages) rocq-core;
