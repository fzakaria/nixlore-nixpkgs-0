From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsniff-ng: fix build with GCC 15
Date: Tue, 06 Jan 2026 23:16:35 +0000
Message-ID: <477587.patch.f6f3c09830ab@nixpkgs.nixlore.dev>
In-Reply-To: <477587@nixpkgs.nixlore.dev>
References: <477587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477587/commits/f6f3c09830abe8589f931a05821599434276bb02
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsniff-ng/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netsniff-ng/package.nix b/pkgs/by-name/ne/netsniff-ng/package.nix
index 118b70c858e2..94109f2d976d 100644
--- a/pkgs/by-name/ne/netsniff-ng/package.nix
+++ b/pkgs/by-name/ne/netsniff-ng/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   bison,
   flex,
@@ -30,6 +31,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-P1xZqhZ/HJV3fAvh4xhhApZ0+FLDFqvYrZlbvb+FV7I=";
   };
 
+  patches = [
+    # GCC 15 compatibility
+    (fetchpatch {
+      url = "https://github.com/netsniff-ng/netsniff-ng/commit/1af7ae33e3e8178ab5c649c3a52838d4375c4228.patch";
+      sha256 = "sha256-aNV1Srnr396HsyAKVQoCeGBo/oduxLrUidlZLuI5Rlk=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     flex
