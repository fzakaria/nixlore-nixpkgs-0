From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcalib: fix build
Date: Tue, 07 Oct 2025 11:07:26 +0000
Message-ID: <449467.patch.0ba3fc900389@nixpkgs.nixlore.dev>
In-Reply-To: <449467@nixpkgs.nixlore.dev>
References: <449467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449467/commits/0ba3fc900389bedcc986a081e8e7aca2b58c2a7c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulls a patch from upstream which bumps the minimum cmake version.
---
 pkgs/by-name/xc/xcalib/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index 515fb2b9cc8a..0ad51f9ee12f 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -8,6 +8,7 @@
   libXxf86vm,
   libXrandr,
   samurai,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-o0pizV4Qrb9wfVKVNH2Ifb9tr7N7iveVHQB39WVCl8w=";
   };
 
+  patches = [
+    # bump min cmake to v3.5
+    (fetchpatch {
+      url = "https://codeberg.org/OpenICC/xcalib/commit/e8566ead8c043b5f0003c3613b91deab6430eac8.patch";
+      hash = "sha256-gZc4itfsP5T68ZucdYJWJ4sL11xFaw5ePABsmEYHxrU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
