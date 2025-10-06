From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oggvideotools: fix build against CMake >= 4.0
Date: Mon, 06 Oct 2025 12:32:12 +0000
Message-ID: <449118.patch.469520e23d98@nixpkgs.nixlore.dev>
In-Reply-To: <449118@nixpkgs.nixlore.dev>
References: <449118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449118/commits/469520e23d9875c4b41e15635a78bc7a554b4305
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/oggvideotools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/og/oggvideotools/package.nix b/pkgs/by-name/og/oggvideotools/package.nix
index 11916fc4a790..7b8c476294a9 100644
--- a/pkgs/by-name/og/oggvideotools/package.nix
+++ b/pkgs/by-name/og/oggvideotools/package.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation rec {
     libvorbis
   ];
 
+  cmakeFlags = [
+    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/command/cmake_minimum_required.html)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
+  ];
+
   meta = with lib; {
     description = "Toolbox for manipulating and creating Ogg video files";
     homepage = "http://www.streamnik.de/oggvideotools.html";
