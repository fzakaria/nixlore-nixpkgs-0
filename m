From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openhmd: fix CMake 4 build
Date: Tue, 23 Sep 2025 16:36:21 +0000
Message-ID: <445579.patch.3a3d97eba636@nixpkgs.nixlore.dev>
In-Reply-To: <445579@nixpkgs.nixlore.dev>
References: <445579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445579/commits/3a3d97eba636d490644dcac645e5adda5f0ddff0
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openhmd is unmaintained so substituting for CMake 4 compat

See #445575 to decide if something should be done about OpenHMD being
unmaintained
---
 pkgs/by-name/op/openhmd/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openhmd/package.nix b/pkgs/by-name/op/openhmd/package.nix
index 01fc1d072edf..6795d1aa8563 100644
--- a/pkgs/by-name/op/openhmd/package.nix
+++ b/pkgs/by-name/op/openhmd/package.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
     sha256 = "1hkpdl4zgycag5k8njvqpx01apxmm8m8pvhlsxgxpqiqy9a38ccg";
   };
 
+  # substitute for CMake 4 compat
+  # "OpenHMD is currently NOT ACTIVELY MAINTAINED" in upstream README
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
