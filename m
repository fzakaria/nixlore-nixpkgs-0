From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] armips: Fix compatibility with more recent CMake
Date: Mon, 06 Oct 2025 16:31:56 +0000
Message-ID: <449192.patch.c063a6f215c2@nixpkgs.nixlore.dev>
In-Reply-To: <449192@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192/commits/c063a6f215c2e3164db0609a007f2952073349d1
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armips/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/armips/package.nix b/pkgs/by-name/ar/armips/package.nix
index 047ee07e522d..38a741b51356 100644
--- a/pkgs/by-name/ar/armips/package.nix
+++ b/pkgs/by-name/ar/armips/package.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail c++11 c++17
+      --replace-fail c++11 c++17 \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.13)" # done by https://github.com/Kingcom/armips/commit/e1ed5bf0f4565250b98b0ddfb9112f15dc8e8e3b upstream, patch not directly compatible
   '';
 
   nativeBuildInputs = [ cmake ];
