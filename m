From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] localproxy: fix build with boost 1.89
Date: Wed, 01 Apr 2026 21:43:38 +0000
Message-ID: <505830.patch.b7dd6ebb7937@nixpkgs.nixlore.dev>
In-Reply-To: <505830@nixpkgs.nixlore.dev>
References: <505830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505830/commits/b7dd6ebb793756b95d41e3c44f51d7d1c2c06fab
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boost 1.89 removed the boost_system stub library. Remove the `system`
component from the find_package call.
---
 pkgs/by-name/lo/localproxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/localproxy/package.nix b/pkgs/by-name/lo/localproxy/package.nix
index 89c8e45be70a..bcc43899c26c 100644
--- a/pkgs/by-name/lo/localproxy/package.nix
+++ b/pkgs/by-name/lo/localproxy/package.nix
@@ -54,6 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ./CMakeLists.txt --replace-fail \
       "cmake_minimum_required(VERSION 3.2 FATAL_ERROR)" \
       "cmake_minimum_required(VERSION 4.0)"
+
+    # boost 1.89 removed the boost_system stub library
+    substituteInPlace CMakeLists.txt --replace-fail ' system' ""
   '';
 
   # causes redefinition of _FORTIFY_SOURCE
