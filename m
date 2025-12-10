From: "Kornelijus Survila" <kornholijo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] foundationdb: do not statically link libcxx/libstdc++/libgcc
Date: Wed, 10 Dec 2025 09:12:58 +0000
Message-ID: <469534.patch.7d831bec51b3@nixpkgs.nixlore.dev>
In-Reply-To: <469534@nixpkgs.nixlore.dev>
References: <469534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469534/commits/7d831bec51b321f7d875abfcb3440716b909c746
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FDB defaults to statically linking libcxx, libstdc++, and libgcc. This leads
to non-obvious problems when the dependencies bring in their own copies. Do
not do that as we're not trying to build and package portable binaries.

Fixes #319537.
Fixes #378888.
---
 pkgs/by-name/fo/foundationdb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index bea37684bd7b..4929c546d61c 100644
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
