From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] persistent-cache-cpp: Change C++ standard to C++17
Date: Fri, 18 Jul 2025 22:17:53 +0000
Message-ID: <426506.patch.1e4fe590114b@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/1e4fe590114bf837395551dd36bc29c4613c86b5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTest 1.17.0 demands it.
---
 pkgs/by-name/pe/persistent-cache-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
index ac8c0c7c6a4e..df9e2845c9a7 100644
--- a/pkgs/by-name/pe/persistent-cache-cpp/package.nix
+++ b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch =
     ''
+      # GTest needs C++17
+      # Remove when https://gitlab.com/ubports/development/core/lib-cpp/persistent-cache-cpp/-/merge_requests/19 merged & in release
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'std=c++14' 'std=c++17'
+
       # Wrong concatenation
       substituteInPlace data/libpersistent-cache-cpp.pc.in \
         --replace "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "\''${prefix}/lib"
