From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] coqPackages.mathcomp-bigenough: add version guard
Date: Sun, 26 Apr 2026 10:56:50 +0000
Message-ID: <513668.patch.e0eee16f80e3@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/e0eee16f80e3b341159b7ae876153cb024d5f6b3
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/coq-modules/mathcomp-bigenough/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
index 15bf8d24756d..3f2b27a0deaf 100644
--- a/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-bigenough/default.nix
@@ -41,9 +41,14 @@ let
       license = lib.licenses.cecill-b;
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then
+      coq.rocqPackages ? mathcomp-bigenough
+    else
+      lib.versionAtLeast version "1.0.4";
 in
 # this is just a wrapper for rocqPackages.mathcomp-bigenough for Rocq >= 9.0
-if coq.rocqPackages ? mathcomp-bigenough then
+if useRocqPackages then
   coq.rocqPackages.mathcomp-bigenough.override {
     inherit version mathcomp-boot;
     inherit (coq.rocqPackages) rocq-core;
