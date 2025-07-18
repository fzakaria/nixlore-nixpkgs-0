From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] properties-cpp: Change C++ standard to C++17
Date: Fri, 18 Jul 2025 22:17:54 +0000
Message-ID: <426506.patch.4ef37a80d798@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/4ef37a80d798b6cd75a29c39e7f8194409f44eaa
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTest 1.17.0 demands it.
---
 pkgs/by-name/pr/properties-cpp/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/properties-cpp/package.nix b/pkgs/by-name/pr/properties-cpp/package.nix
index 887c1e2eeec9..389987a9f776 100644
--- a/pkgs/by-name/pr/properties-cpp/package.nix
+++ b/pkgs/by-name/pr/properties-cpp/package.nix
@@ -23,9 +23,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C/BDEuKNMQHOjATO5aWBptjIlgfv6ykzjFAsHb6uP3Q=";
   };
 
-  postPatch = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    sed -i "/add_subdirectory(tests)/d" CMakeLists.txt
-  '';
+  postPatch =
+    ''
+      # GTest needs C++17
+      # Remove when https://gitlab.com/ubports/development/core/lib-cpp/properties-cpp/-/merge_requests/3 merged & in release
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'std=c++14' 'std=c++17'
+    ''
+    + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+      sed -i "/add_subdirectory(tests)/d" CMakeLists.txt
+    '';
 
   strictDeps = true;
 
