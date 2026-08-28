From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/82] ldb: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:10:51 +0000
Message-ID: <557451.patch.53c393eb115c@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/53c393eb115c6f5db389bf033ee134b92c17e288
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/ld/ldb/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ld/ldb/package.nix b/pkgs/by-name/ld/ldb/package.nix
index 04d9e7d645bd..45e3f142befb 100644
--- a/pkgs/by-name/ld/ldb/package.nix
+++ b/pkgs/by-name/ld/ldb/package.nix
@@ -17,6 +17,7 @@
   buildPackages,
   libxcrypt,
   testers,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,16 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  patches = [
+    # Fix rep_memset_s calling C23 memset_explicit with wrong arg count (4 instead of 3).
+    # Upstream samba commit 04e0fb9b2d; later reworked more broadly in ef08be24e9 and 3e81b73a05
+    # which replace memset_s with memset_explicit entirely, but those don't apply to ldb 2.9.2.
+    (fetchpatch {
+      url = "https://gitlab.com/samba-team/samba/-/commit/04e0fb9b2d1d87516f1331096c78e8355b4fa9f3.patch";
+      hash = "sha256-sBqtVwGBXseCAMlv3QaiSYQmOw7H4cAJwc0Ey5yD6Os=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3
