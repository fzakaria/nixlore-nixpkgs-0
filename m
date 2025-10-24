From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doctest: fix static build
Date: Fri, 24 Oct 2025 17:38:02 +0000
Message-ID: <455309.patch.7b4aed5b3948@nixpkgs.nixlore.dev>
In-Reply-To: <455309@nixpkgs.nixlore.dev>
References: <455309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455309/commits/7b4aed5b3948114d1ce43758d68050d2bc5740fb
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the examples/tests doctest tries to build involves a dynamic library,
which fails with the usual linker errors on static platforms. Disable them in
this case to fix the build.
---
 pkgs/by-name/do/doctest/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/doctest/package.nix b/pkgs/by-name/do/doctest/package.nix
index 590252b0fdad..b7c486f4d576 100644
--- a/pkgs/by-name/do/doctest/package.nix
+++ b/pkgs/by-name/do/doctest/package.nix
@@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [
+    (lib.cmakeBool "DOCTEST_WITH_TESTS" false)
+  ];
+
   doCheck = true;
 
   # Fix the build with LLVM 21 / GCC 15.
