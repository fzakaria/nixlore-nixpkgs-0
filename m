From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeek: fix build
Date: Thu, 17 Jul 2025 03:08:04 +0000
Message-ID: <425981.patch.bf0303e35caa@nixpkgs.nixlore.dev>
In-Reply-To: <425981@nixpkgs.nixlore.dev>
References: <425981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425981/commits/bf0303e35caa40a854c96553764adf98ede2c81a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeek/broker/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeek/broker/default.nix b/pkgs/by-name/ze/zeek/broker/default.nix
index bd2591019582..02268e98a11c 100644
--- a/pkgs/by-name/ze/zeek/broker/default.nix
+++ b/pkgs/by-name/ze/zeek/broker/default.nix
@@ -66,9 +66,14 @@ stdenv.mkDerivation rec {
     ./0001-Fix-include-path-in-exported-CMake-targets.patch
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace bindings/python/CMakeLists.txt --replace " -u -r" ""
-  '';
+  postPatch =
+    # tests/benchmark/broker-benchmark.cc:138:12: error: 'sort' is not a member of 'std'; did you mean 'qsort'?
+    ''
+      sed -i "1i #include <algorithm>" tests/benchmark/broker-benchmark.cc
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace bindings/python/CMakeLists.txt --replace " -u -r" ""
+    '';
 
   nativeBuildInputs = [
     cmake
