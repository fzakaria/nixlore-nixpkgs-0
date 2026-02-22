From: "Tobiasz Laskowski" <tobil4sk@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hashlink: backport CMakeLists.txt version fix
Date: Sun, 22 Feb 2026 05:17:31 +0000
Message-ID: <492942.patch.15fbd2d84e55@nixpkgs.nixlore.dev>
In-Reply-To: <492942@nixpkgs.nixlore.dev>
References: <492942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492942/commits/15fbd2d84e55d676c24825766c81296002eef36b
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashlink/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index ed3023382bff..2e0a6a731606 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -28,6 +28,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-nVr+fDdna8EEHvIiXsccWFRTYzXfb4GG1zrfL+O6zLA=";
   };
 
+  # backport of https://github.com/HaxeFoundation/hashlink/pull/767
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+     --replace-warn \
+       "cmake_minimum_required(VERSION 3.1)" \
+       "cmake_minimum_required(VERSION 3.13)"
+  '';
+
   buildInputs = [
     libGL
     libGLU
