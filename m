From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lolcode: fix build with cmake4
Date: Wed, 22 Oct 2025 10:10:45 +0000
Message-ID: <454502.patch.0f4e226176b3@nixpkgs.nixlore.dev>
In-Reply-To: <454502@nixpkgs.nixlore.dev>
References: <454502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454502/commits/0f4e226176b329b0e49c87a2cbe22482350d1486
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lolcode/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lo/lolcode/package.nix b/pkgs/by-name/lo/lolcode/package.nix
index ff96112289c1..0a61347d282c 100644
--- a/pkgs/by-name/lo/lolcode/package.nix
+++ b/pkgs/by-name/lo/lolcode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   doxygen,
   cmake,
@@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-VMBW3/sw+1kI6iuOckSPU1TIeY6QORcSfFLFkRYw3Gs=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "cmake4-fix";
+      url = "https://github.com/justinmeza/lci/commit/42ac17a22ddce737664b39a50442e6623a7e51a2.patch?full_index=1";
+      hash = "sha256-UwsR13lAkSz4gFHS28MyS9Nd7oyfQR+0BCp2lFs5UP4=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
