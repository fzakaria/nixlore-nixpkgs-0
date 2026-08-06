From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feather: fix build with zxing-cpp 3
Date: Thu, 06 Aug 2026 12:05:24 +0000
Message-ID: <549857.patch.0ae7c35c289a@nixpkgs.nixlore.dev>
In-Reply-To: <549857@nixpkgs.nixlore.dev>
References: <549857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549857/commits/0ae7c35c289a4286ba2f56685eac7b6048d9afc2
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
index b26212554a7f..6af4f3ef3c02 100644
--- a/pkgs/by-name/fe/feather/package.nix
+++ b/pkgs/by-name/fe/feather/package.nix
@@ -3,6 +3,7 @@
   boost186,
   cmake,
   fetchFromGitHub,
+  fetchpatch2,
   hidapi,
   lib,
   libsodium,
@@ -33,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "0001-zxing-3-compat.patch";
+      url = "https://github.com/feather-wallet/feather/commit/9b17ffd1f783689c835da3ce22996a25d8221806.patch?full_index=1";
+      hash = "sha256-o4Tq6Dg5xrkF1eoGw0uuN9GiW4+FCnswx6//PYYA34w=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
