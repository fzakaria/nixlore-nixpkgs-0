From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] onetbb: fix nullptr deref in hwloc probe
Date: Wed, 23 Sep 2026 07:02:37 +0000
Message-ID: <566094.patch.e19b7d221ab5@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/e19b7d221ab55887ea6f755e3d54e730d6f52f9a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes OpenVINO CPU plugin initialization in the Nix sandbox.
---
 .../on/onetbb/fix-hwloc-nullptr-deref.patch       | 15 +++++++++++++++
 pkgs/by-name/on/onetbb/package.nix                |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/on/onetbb/fix-hwloc-nullptr-deref.patch

diff --git a/pkgs/by-name/on/onetbb/fix-hwloc-nullptr-deref.patch b/pkgs/by-name/on/onetbb/fix-hwloc-nullptr-deref.patch
new file mode 100644
index 000000000000..65b69293e155
--- /dev/null
+++ b/pkgs/by-name/on/onetbb/fix-hwloc-nullptr-deref.patch
@@ -0,0 +1,15 @@
+diff --git a/src/tbbbind/tbb_bind.cpp b/src/tbbbind/tbb_bind.cpp
+index 26fa6747..2adccea5 100644
+--- a/src/tbbbind/tbb_bind.cpp
++++ b/src/tbbbind/tbb_bind.cpp
+@@ -268,7 +268,9 @@ private:
+         // this function calls the interface that is available in the HWLOC 2.5 only.
+ #if HWLOC_API_VERSION >= 0x20500
+         auto some_core = hwloc_get_next_obj_by_type(topology, HWLOC_OBJ_CORE, nullptr);
+-        hwloc_get_obj_with_same_locality(topology, some_core, HWLOC_OBJ_CORE, nullptr, nullptr, 0);
++        if (some_core) {
++            hwloc_get_obj_with_same_locality(topology, some_core, HWLOC_OBJ_CORE, nullptr, nullptr, 0);
++        }
+ #endif
+     }
+ 
diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 3ab06b8bc1f7..bf9ed333195e 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     #
     # <https://github.com/uxlfoundation/oneTBB/pull/1849>
     ./fix-libtbbmalloc-dlopen.patch
+
+    # <https://github.com/uxlfoundation/oneTBB/pull/2194>
+    ./fix-hwloc-nullptr-deref.patch
   ];
 
   nativeBuildInputs = [
