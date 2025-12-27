From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coordgenlibs: fix build with gcc 15
Date: Sat, 27 Dec 2025 15:14:49 +0000
Message-ID: <474577.patch.6005e9e02f82@nixpkgs.nixlore.dev>
In-Reply-To: <474577@nixpkgs.nixlore.dev>
References: <474577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474577/commits/6005e9e02f82d940c7e28d8f70c9f579a91fe592
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coordgenlibs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/coordgenlibs/package.nix b/pkgs/by-name/co/coordgenlibs/package.nix
index eb421a3534bc..be43103068bb 100644
--- a/pkgs/by-name/co/coordgenlibs/package.nix
+++ b/pkgs/by-name/co/coordgenlibs/package.nix
@@ -45,6 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
         'cmake_minimum_required(VERSION 3.5)'
   '';
 
+  cmakeFlags = [
+    # Be more permissive to compiler warnings
+    # Fix the new -Wrestrict warning in gcc 15 blocking build
+    # https://github.com/schrodinger/coordgenlibs/issues/137
+    (lib.cmakeBool "COORDGEN_RIGOROUS_BUILD" false)
+  ];
+
   doCheck = true;
 
   # Fix the build with Clang 20.
