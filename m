From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hyperscan: Explicitly use vectorscan
Date: Tue, 27 Oct 2026 12:10:16 +0000
Message-ID: <579636.patch.e2f0b2f1dc72@nixpkgs.nixlore.dev>
In-Reply-To: <579636@nixpkgs.nixlore.dev>
References: <579636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579636/commits/e2f0b2f1dc72d0041e22de19dd315df4a22bd70a
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyperscan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index 9fa584fe89bd..5fcdb14b8e81 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -14,9 +14,9 @@
 }:
 let
   lib-deps = symlinkJoin {
-    name = "hyperscan-static-deps";
+    name = "vectorscan-static-deps";
     paths = [
-      (pkgs.hyperscan.override { withStatic = true; })
+      (pkgs.vectorscan.override { enableShared = false; })
       pcre2
     ];
   };
