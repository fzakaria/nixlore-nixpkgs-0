From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcsptr: fix build with CMake 4.0
Date: Mon, 06 Oct 2025 07:08:11 +0000
Message-ID: <449046.patch.c18cbf88ca78@nixpkgs.nixlore.dev>
In-Reply-To: <449046@nixpkgs.nixlore.dev>
References: <449046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449046/commits/c18cbf88ca78340e050c72b7bc77b7222543d5cd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't seen a single commit in the last four years, and there's
no `cmake_minimum_required` present in CMakeLists.txt at all, so setting
CMAKE_POLICY_VERSION_MINIMUM manually it is.
---
 pkgs/by-name/li/libcsptr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcsptr/package.nix b/pkgs/by-name/li/libcsptr/package.nix
index d055ec74479f..1b1e0ba59ac9 100644
--- a/pkgs/by-name/li/libcsptr/package.nix
+++ b/pkgs/by-name/li/libcsptr/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+  ];
+
   meta = with lib; {
     description = "Smart pointer constructs for the (GNU) C programming language";
     homepage = "https://github.com/Snaipe/libcsptr";
