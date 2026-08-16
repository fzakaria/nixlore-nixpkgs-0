From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-appraise: fix version, modernize
Date: Sun, 16 Aug 2026 00:45:25 +0000
Message-ID: <553168.patch.e988fcaa9338@nixpkgs.nixlore.dev>
In-Reply-To: <553168@nixpkgs.nixlore.dev>
References: <553168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553168/commits/e988fcaa9338064665d87f13629b2f098317f62c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-appraise/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-appraise/package.nix b/pkgs/by-name/gi/git-appraise/package.nix
index e67cfb39ad6f..6839bfa27d74 100644
--- a/pkgs/by-name/gi/git-appraise/package.nix
+++ b/pkgs/by-name/gi/git-appraise/package.nix
@@ -6,13 +6,18 @@
 
 buildGoModule {
   pname = "git-appraise";
-  version = "unstable-2022-04-13";
+  version = "0.7-unstable-2022-04-13";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "git-appraise";
     rev = "99aeb0e71544d3e1952e208c339b1aec70968cf3";
-    sha256 = "sha256-TteTI8yGP2sckoJ5xuBB5S8xzm1upXmZPlcDLvXZrpc=";
+    hash = "sha256-TteTI8yGP2sckoJ5xuBB5S8xzm1upXmZPlcDLvXZrpc=";
   };
 
   vendorHash = "sha256-Lzq4qpDAUjKFA2T685eW9NCfzEhDsn5UR1A1cIaZadE=";
