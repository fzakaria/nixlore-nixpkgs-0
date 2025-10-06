From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pingtcp: fix build against CMake >= 4.0
Date: Mon, 06 Oct 2025 13:20:55 +0000
Message-ID: <449136.patch.fb7a9db84174@nixpkgs.nixlore.dev>
In-Reply-To: <449136@nixpkgs.nixlore.dev>
References: <449136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449136/commits/fb7a9db84174c249cc665a800a4b48f37e59fc11
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtcp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pingtcp/package.nix b/pkgs/by-name/pi/pingtcp/package.nix
index 7b5645bb821f..0fa922483fcc 100644
--- a/pkgs/by-name/pi/pingtcp/package.nix
+++ b/pkgs/by-name/pi/pingtcp/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/command/cmake_minimum_required.html)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
+  ];
+
   doCheck = false;
 
   postInstall = ''
