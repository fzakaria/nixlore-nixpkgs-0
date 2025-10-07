From: "Joshua Park" <git@joshprk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmark-gfm: fix cmake 4 build errors
Date: Tue, 07 Oct 2025 16:58:13 +0000
Message-ID: <449569.patch.41c53e61fa77@nixpkgs.nixlore.dev>
In-Reply-To: <449569@nixpkgs.nixlore.dev>
References: <449569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449569/commits/41c53e61fa77fe16d8b483846ee52d9be2fcc8d0
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmark-gfm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cm/cmark-gfm/package.nix b/pkgs/by-name/cm/cmark-gfm/package.nix
index 645a7aabfbce..1ea91aaa9751 100644
--- a/pkgs/by-name/cm/cmark-gfm/package.nix
+++ b/pkgs/by-name/cm/cmark-gfm/package.nix
@@ -15,6 +15,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-HiSGtRsSbW03R6aKoMVVFOLrwP5aXtpeXUC/bE5M/qo=";
   };
 
+  # Fix the build with CMake 4.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 3.0)" \
+      "cmake_minimum_required(VERSION 3.13)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   doCheck = true;
