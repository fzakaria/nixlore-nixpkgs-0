From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] read-edid: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:31:44 +0000
Message-ID: <444862.patch.cb8434d3777d@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/cb8434d3777daf5c51e14cb588fc777d9a2b8de3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/read-edid/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/read-edid/package.nix b/pkgs/by-name/re/read-edid/package.nix
index 09224699b0b8..a1aa288b72d2 100644
--- a/pkgs/by-name/re/read-edid/package.nix
+++ b/pkgs/by-name/re/read-edid/package.nix
@@ -18,7 +18,10 @@ stdenv.mkDerivation rec {
   patches = [ ./fno-common.patch ];
 
   postPatch = ''
-    substituteInPlace CMakeLists.txt --replace 'COPYING' 'LICENSE'
+    substituteInPlace CMakeLists.txt --replace-fail 'COPYING' 'LICENSE'
+
+    # cmake 4 compatibility, upstream is dead
+    substituteInPlace CMakeLists.txt --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required (VERSION 3.10)"
   '';
 
   nativeBuildInputs = [ cmake ];
