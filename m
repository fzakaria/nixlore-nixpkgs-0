From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdicom: Modernize and fix cross build
Date: Tue, 06 Oct 2026 08:18:22 +0000
Message-ID: <570804.patch.06a168aa0ab0@nixpkgs.nixlore.dev>
In-Reply-To: <570804@nixpkgs.nixlore.dev>
References: <570804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570804/commits/06a168aa0ab0edf7b1a94e7f562774f314a84711
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdicom/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdicom/package.nix b/pkgs/by-name/li/libdicom/package.nix
index 30ee3e767fd2..9b639824a896 100644
--- a/pkgs/by-name/li/libdicom/package.nix
+++ b/pkgs/by-name/li/libdicom/package.nix
@@ -21,7 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Z1x6pA4oRDtrf9tRAnpJ0e+mmh6nSCIpQrtQGSyxFak=";
   };
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    uthash
+  ];
 
   buildInputs = [ uthash ] ++ lib.optionals (finalAttrs.finalPackage.doCheck) [ check ];
 
