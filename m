From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5: 1.14.6 -> 2.2.0
Date: Mon, 23 Nov 2026 19:31:31 +0000
Message-ID: <592191.r6028132524@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191#pullrequestreview-6028132524
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The nix-diff between hdf5_2 before this PR & hdf5 after this PR is pretty minimal, but there is a small diff:
```fish
> diff -U100 (nix derivation show /nix/store/xbya16yvqfiln32924r3hzq6ycbhfhcx-hdf5-cpp-2.2.0-unstable-2026-11-04.drv | jq -r '."/nix/store/xbya16yvqfiln32924r3hzq6ycbhfhcx-hdf5-cpp-2.2.0-unstable-2026-11-04.dr
v".env.__json|fromjson|.postPatch' | psub) (nix derivation show /nix/store/k9v93yb366kjvdwhnq7ymba53l6ip1s5-hdf5-cpp-2.2.0-unstable-2026-11-04.drv | jq -r '."/nix/store/k9v93yb366kjvdwhnq7ymba53l6ip1s5-hdf5-cp
p-2.2.0-unstable-2026-11-04.drv".env.__json|fromjson|.postPatch' | psub)
```
```patch
--- /tmp/.psub.GDaPqQ   2026-11-23 14:17:32.693967692 -0500
+++ /tmp/.psub.5nLDgA   2026-11-23 14:17:32.881548573 -0500
@@ -1,27 +1,31 @@
 substituteInPlace src/CMakeLists.txt fortran/src/CMakeLists.txt c++/src/CMakeLists.txt hl/c++/src/CMakeLists.txt hl/fortran/src/CMakeLists.txt hl/src/CMakeLists.txt \
   --replace-fail '\${exec_prefix}/${HDF5_INSTALL_LIB_DIR}' '"${HDF5_INSTALL_LIB_DIR}"' \
   --replace-fail '\${prefix}/${HDF5_INSTALL_INCLUDE_DIR}' '"${HDF5_INSTALL_INCLUDE_DIR}"'

 # HDF5_INSTALL_INCLUDE_DIR is absolute (CMAKE_INSTALL_INCLUDEDIR), so prefixing
 # it with $<INSTALL_PREFIX> yields ${_IMPORT_PREFIX}//nix/store/... in the
 # exported targets. INSTALL_INTERFACE handles relative paths on its own.
-for f in $(grep -rlF --include=CMakeLists.txt '$<INSTALL_PREFIX>/${HDF5_INSTALL_INCLUDE_DIR}' .); do
-  substituteInPlace "$f" \
-    --replace-fail '$<INSTALL_PREFIX>/${HDF5_INSTALL_INCLUDE_DIR}' "\${HDF5_INSTALL_INCLUDE_DIR}"
+# The same applies to HDF5_INSTALL_MODULE_DIR (Fortran modules), which is
+# derived from HDF5_INSTALL_INCLUDE_DIR.
+for dir in HDF5_INSTALL_INCLUDE_DIR HDF5_INSTALL_MODULE_DIR; do
+  for f in $(grep -rlF --include=CMakeLists.txt "\$<INSTALL_PREFIX>/\${$dir}" .); do
+    substituteInPlace "$f" \
+      --replace-fail "\$<INSTALL_PREFIX>/\${$dir}" "\${$dir}"
+  done
 done

 # The hardcoded relative "include" is resolved against $out, which has no headers.
 for f in $(grep -rlF --include=CMakeLists.txt 'INCLUDES DESTINATION include' .); do
   substituteInPlace "$f" \
     --replace-fail 'INCLUDES DESTINATION include' "INCLUDES DESTINATION \${HDF5_INSTALL_INCLUDE_DIR}"
 done

 # The install prefix variables are a mess and break with abolsute paths,
 # as well as don't seem to know what is what.
 #
 # I'm not confident this is comepletly correct yet, but needs something to
 # use it.
 substituteInPlace config/install/hdf5-config.cmake.in \
   --replace-fail '"@PACKAGE_CURRENT_BUILD_DIR@/bin"' '"/04f3da1kmbr67m3gzxikmsl4vjz5zf777sv6m14ahv22r65aac9m"' \
   --replace-fail "@PACKAGE_SHARE_INSTALL_DIR@" "/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/lib/cmake/hdf5"
```
I was able to build & run `vips` (see above) so this looks good to me.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
