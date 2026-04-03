From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtx: fix build failure
Date: Fri, 03 Apr 2026 23:12:50 +0000
Message-ID: <506434.patch.588bc1493fc5@nixpkgs.nixlore.dev>
In-Reply-To: <506434@nixpkgs.nixlore.dev>
References: <506434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506434/commits/588bc1493fc5b50367ee00c4c3c02940b85ffdaf
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mtx was redefining bool manually, causing the build to fail
---
 pkgs/by-name/mt/mtx/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mt/mtx/package.nix b/pkgs/by-name/mt/mtx/package.nix
index 84132c8ae790..8f2e42a3ddd3 100644
--- a/pkgs/by-name/mt/mtx/package.nix
+++ b/pkgs/by-name/mt/mtx/package.nix
@@ -13,6 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0261c5e90b98b6138cd23dadecbc7bc6e2830235145ed2740290e1f35672d843";
   };
 
+  postPatch = ''
+    substituteInPlace mtx.h                     \
+      --replace-fail                            \
+        "typedef enum { false, true } boolean;" \
+        "typedef bool boolean;"
+  '';
+
   doCheck = false;
 
   meta = {
