From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdmfec: fix build
Date: Sat, 04 Oct 2025 03:13:57 +0000
Message-ID: <448419.patch.201a381a4c21@nixpkgs.nixlore.dev>
In-Reply-To: <448419@nixpkgs.nixlore.dev>
References: <448419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448419/commits/201a381a4c21aadf0c56e5ad0dd7cbb4335ef10e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdmfec/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vd/vdmfec/package.nix b/pkgs/by-name/vd/vdmfec/package.nix
index 6b9f4387be87..2815e5ae92df 100644
--- a/pkgs/by-name/vd/vdmfec/package.nix
+++ b/pkgs/by-name/vd/vdmfec/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +14,10 @@ stdenv.mkDerivation rec {
     sha256 = "0i7q4ylx2xmzzq778anpkj4nqir5gf573n1lbpxnbc10ymsjq2rm";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
   meta = with lib; {
     description = "Program that adds error correction blocks";
     homepage = "http://members.tripod.com/professor_tom/archives/index.html";
