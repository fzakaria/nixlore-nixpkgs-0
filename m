From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslls: fix build with GCC 15
Date: Mon, 19 Jan 2026 13:20:22 +0000
Message-ID: <481631.patch.7a92a8f5d68e@nixpkgs.nixlore.dev>
In-Reply-To: <481631@nixpkgs.nixlore.dev>
References: <481631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481631/commits/7a92a8f5d68ede02ed4bb7072a4e18fa2487fb4a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/gl/glslls/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glslls/package.nix b/pkgs/by-name/gl/glslls/package.nix
index e09a9bc35e6c..a8db204b1090 100644
--- a/pkgs/by-name/gl/glslls/package.nix
+++ b/pkgs/by-name/gl/glslls/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wi1QiqaWRh1DmIhwmu94lL/4uuMv6DnB+whM61Jg1Zs=";
   };
 
+  # Fix build with GCC 15
+  postPatch = ''
+    sed -i "1i #include <cstdint>" externals/glslang/SPIRV/SpvBuilder.h
+  '';
+
   nativeBuildInputs = [
     python3
     cmake
