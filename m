From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libutp: fix build with cmake 4
Date: Tue, 07 Oct 2025 10:31:56 +0000
Message-ID: <449457.patch.925f3bdf356e@nixpkgs.nixlore.dev>
In-Reply-To: <449457@nixpkgs.nixlore.dev>
References: <449457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449457/commits/925f3bdf356e6a36955f8bc6610f45a308e4a6c7
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libutp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libutp/package.nix b/pkgs/by-name/li/libutp/package.nix
index 21d49ed832c3..2673e223b2ed 100644
--- a/pkgs/by-name/li/libutp/package.nix
+++ b/pkgs/by-name/li/libutp/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "libutp";
-  version = "unstable-2017-01-02";
+  version = "0-unstable-2017-01-02";
 
   src = fetchFromGitHub {
     # Use transmission fork from post-3.3-transmission branch
@@ -17,6 +17,15 @@ stdenv.mkDerivation {
     sha256 = "CvuZLOBksIl/lS6LaqOIuzNvX3ihlIPjI3Eqwo7YJH0=";
   };
 
+  # Compatibility with CMake < 3.5 has been removed from CMake.
+  postPatch = ''
+    substituteInPlace \
+      CMakeLists.txt \
+      --replace-fail \
+      "cmake_minimum_required(VERSION 2.8)" \
+      "cmake_minimum_required(VERSION 3.5)"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
