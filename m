From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgaminggear: fix build with new cmake version
Date: Sat, 15 Nov 2025 23:23:03 +0000
Message-ID: <462076.patch.d9657905790c@nixpkgs.nixlore.dev>
In-Reply-To: <462076@nixpkgs.nixlore.dev>
References: <462076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462076/commits/d9657905790ce95a3e4939e852ae5be9ebfa4018
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgaminggear/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libgaminggear/package.nix b/pkgs/by-name/li/libgaminggear/package.nix
index 46daaf734fb6..504f9e8483bf 100644
--- a/pkgs/by-name/li/libgaminggear/package.nix
+++ b/pkgs/by-name/li/libgaminggear/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch2,
   fetchurl,
   cmake,
   pkg-config,
@@ -23,6 +24,13 @@ stdenv.mkDerivation rec {
     sha256 = "0jf5i1iv8j842imgiixbhwcr6qcwa93m27lzr6gb01ri5v35kggz";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/cmake_min_version.patch?h=libgaminggear&id=bfe7db62db76dbcefa8ba47640a35c80183f91d3";
+      hash = "sha256-loznfqxlucYlDUSYotMdUBmivKu+DD+OYhRIWpcrSgE=";
+    })
+  ];
+
   outputs = [
     "dev"
     "out"
