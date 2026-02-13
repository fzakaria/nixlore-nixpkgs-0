From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digitemp: fix build with gcc 15
Date: Fri, 13 Feb 2026 22:32:53 +0000
Message-ID: <490244.patch.52b8c8b25104@nixpkgs.nixlore.dev>
In-Reply-To: <490244@nixpkgs.nixlore.dev>
References: <490244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490244/commits/52b8c8b251041382141591d01992a371d211f55f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digitemp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/di/digitemp/package.nix b/pkgs/by-name/di/digitemp/package.nix
index d3f654b72813..a31e74e5c2b0 100644
--- a/pkgs/by-name/di/digitemp/package.nix
+++ b/pkgs/by-name/di/digitemp/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
 }:
@@ -15,6 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "19zka5fcdxhhginaspak76l984iqq9v2j6qrwvi5mvca7bcj8f72";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/bcl/digitemp/commit/fa56b0f78d12f97ac44e0a367d413a9e88611d1c.patch?full_index=1";
+      hash = "sha256-1xyVcZKVPtQDPw48i+4Jv9fQCOq46IQZA2wCa5ukr00=";
+    })
+  ];
+
   enableParallelBuilding = true;
 
   makeFlags = [
