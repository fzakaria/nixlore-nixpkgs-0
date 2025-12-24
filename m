From: "Kornelijus Survila" <kornholijo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foundationdb: do not statically link libcxx/libstdc++/libgcc
Date: Wed, 24 Dec 2025 05:56:31 +0000
Message-ID: <473778.patch.69e33a244f96@nixpkgs.nixlore.dev>
In-Reply-To: <473778@nixpkgs.nixlore.dev>
References: <473778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473778/commits/69e33a244f96a928bf66417e403ea3a96fd1318e
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FDB defaults to statically linking libcxx, libstdc++, and libgcc. This leads
to non-obvious problems when the dependencies bring in their own copies. Do
not do that as we're not trying to build and package portable binaries.

Fixes #319537.
Fixes #378888.

(cherry picked from commit 7d831bec51b321f7d875abfcb3440716b909c746)
---
 pkgs/by-name/fo/foundationdb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index 4e7b7ee201ab..e4c1b3f5ff0a 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -107,6 +107,12 @@ stdenv.mkDerivation rec {
 
     "-DBUILD_DOCUMENTATION=FALSE"
 
+    # Disable the default static linking to libc++, libstdc++ and libgcc.
+    #
+    # This leads to various, non-obvious problems as our dependencies bring in
+    # their own copies of these libraries.
+    "-DSTATIC_LINK_LIBCXX=FALSE"
+
     # LTO brings up overall build time, but results in much smaller
     # binaries for all users and the cache.
     "-DUSE_LTO=ON"
