From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] klee: make tests more verbose
Date: Fri, 22 Aug 2025 16:54:55 +0000
Message-ID: <435927.patch.13a49270e580@nixpkgs.nixlore.dev>
In-Reply-To: <435927@nixpkgs.nixlore.dev>
References: <435927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435927/commits/13a49270e5802216269ad7924bdba09a3821952a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index c85e961d6bf3..ebaa2c88f40a 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -111,6 +111,7 @@ llvmPackages.stdenv.mkDerivation rec {
       "-DENABLE_POSIX_RUNTIME=${onOff true}"
       "-DENABLE_UNIT_TESTS=${onOff true}"
       "-DENABLE_SYSTEM_TESTS=${onOff true}"
+      "-DLIT_ARGS=--verbose"
       "-DGTEST_SRC_DIR=${gtest.src}"
       "-DGTEST_INCLUDE_DIR=${gtest.src}/googletest/include"
       "-Wno-dev"
@@ -119,6 +120,8 @@ llvmPackages.stdenv.mkDerivation rec {
   # Silence various warnings during the compilation of fortified bitcode.
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-macro-redefined" ];
 
+  env.FILECHECK_OPTS = "--dump-input-filter=all";
+
   prePatch = ''
     patchShebangs --build .
   '';
