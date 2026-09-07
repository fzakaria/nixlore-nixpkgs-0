From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4: enable unit tests with `doCheck`
Date: Mon, 07 Sep 2026 21:51:38 +0000
Message-ID: <561050.patch.1e1669d763e7@nixpkgs.nixlore.dev>
In-Reply-To: <561050@nixpkgs.nixlore.dev>
References: <561050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561050/commits/1e1669d763e7b8b4fa138ab15a2d6909356f2f3f
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

transmission_4 currently builds its unit tests (controlled by the
`ENABLE_TESTING` CMake option, which defaults to true [1]) but doesn't
run them (as `doCheck` is not set). Set the CMake option to the value of
`doCheck` to fix this, and set `doCheck` to true.

[1]: https://github.com/transmission/transmission/blob/48835c6660a7a3730b5a122bb7b88909997addbe/CMakeLists.txt#L76
---
 pkgs/by-name/tr/transmission_4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 09da3aeeb134..691404b21ad7 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   __structuredAttrs = true;
+  doCheck = true;
 
   patches = [
     ./0001-Skip-bundle-fixup.patch
@@ -99,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "ENABLE_GTK" enableGTK)
     (cmakeBool "ENABLE_MAC" enableMac)
     (cmakeBool "ENABLE_QT" enableQt)
+    (cmakeBool "ENABLE_TESTS" finalAttrs.doCheck)
     (cmakeBool "INSTALL_LIB" installLib)
     (cmakeBool "RUN_CLANG_TIDY" false)
   ]
