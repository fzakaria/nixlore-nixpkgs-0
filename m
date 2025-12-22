From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpst: fix build with gcc15
Date: Mon, 22 Dec 2025 07:25:03 +0000
Message-ID: <473204.patch.2566d16e29f2@nixpkgs.nixlore.dev>
In-Reply-To: <473204@nixpkgs.nixlore.dev>
References: <473204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473204/commits/2566d16e29f229aa9a927b295d8f0c553ffb34be
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpst/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libpst/package.nix b/pkgs/by-name/li/libpst/package.nix
index e8f4837dc1d1..c759994252b4 100644
--- a/pkgs/by-name/li/libpst/package.nix
+++ b/pkgs/by-name/li/libpst/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   autoreconfHook,
   bzip2,
   doxygen,
@@ -21,6 +22,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-PSkb7rvbSNK5NGCLwGGVtkHaY9Ko9eDThvLp1tBaC0I=";
   };
 
+  patches = [
+    # readpst: Fix a build with gcc/C23 standard
+    (fetchpatch {
+      url = "https://github.com/pst-format/libpst/commit/cc600ee98c4ed23b8ab0bc2cf6b6c6e9cb587e89.patch";
+      hash = "sha256-lD6vJrRbqnlG69+aU0v32UTxD0NfKNr6vPcysXK7ir0=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     doxygen
