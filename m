From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mkl-gnulibs: address review comments
Date: Tue, 07 Jul 2026 14:14:23 +0000
Message-ID: <539283.patch.98c145e5e353@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283/commits/98c145e5e3530c0a8c1afebf5b8293bcbcfbf9c2
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use passthru for blasProvider/provider attrs, referencing finalPackage
  instead of vanilla mkl
- Remove orphaned *iomp*.pc files when deleting libmkl_intel_thread.so

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/mk/mkl-gnulibs/package.nix | 68 +++++++++++++------------
 1 file changed, 36 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix
index 4c837aaae876..79d5bf49f51e 100644
--- a/pkgs/by-name/mk/mkl-gnulibs/package.nix
+++ b/pkgs/by-name/mk/mkl-gnulibs/package.nix
@@ -11,35 +11,39 @@
 # Also, we must delete the libtbb.so in mkl as it ends up being used in rtech,
 # whilst we want the separate version that we compile against which does
 # have headers.
-mkl.overrideAttrs (o: {
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = o.nativeBuildInputs ++ [ gcc ];
-
-  postFixup = (o.postFixup or "") + ''
-    find $out/lib -name '*tbb*' -delete
-
-    rm $out/lib/libmkl_intel_thread.so
-    rm $out/lib/libmkl_intel_thread.so.2
-
-    gcc -shared ${./mkl_rt_shim.c} -o $out/lib/libmkl_rt_shim.so -L$out/lib -fopenmp
-
-    rm $out/lib/libmkl_rt.so.2
-    export gomp_loc=${gcc.cc.lib}
-    substituteAll ${./libmkl_rt.so.in} $out/lib/libmkl_rt.so.2
-
-    # If we call overrideAttrs on mkl to add the templated pc files later, we lose the extra attributes
-    # we are setting, so we do the pc file generation here.
-    substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl.pc
-    # Need slightly different name for numpy, which special cases "mkl"
-    substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl_rt.pc
-  '';
-})
-// {
-  isILP64 = false;
-  implementation = "mkl";
-  blasProvider = mkl;
-  blasImplementation = "mkl";
-  provider = mkl;
-}
+mkl.overrideAttrs (
+  finalAttrs: o: {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = o.nativeBuildInputs ++ [ gcc ];
+
+    postFixup = (o.postFixup or "") + ''
+      find $out/lib -name '*tbb*' -delete
+
+      rm $out/lib/libmkl_intel_thread.so
+      rm $out/lib/libmkl_intel_thread.so.2
+      rm $out/lib/pkgconfig/*iomp*.pc
+
+      gcc -shared ${./mkl_rt_shim.c} -o $out/lib/libmkl_rt_shim.so -L$out/lib -fopenmp
+
+      rm $out/lib/libmkl_rt.so.2
+      export gomp_loc=${gcc.cc.lib}
+      substituteAll ${./libmkl_rt.so.in} $out/lib/libmkl_rt.so.2
+
+      # If we call overrideAttrs on mkl to add the templated pc files later, we lose the extra attributes
+      # we are setting, so we do the pc file generation here.
+      substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl.pc
+      # Need slightly different name for numpy, which special cases "mkl"
+      substituteAll ${./mkl.pc.in} $out/lib/pkgconfig/mkl_rt.pc
+    '';
+
+    passthru = (o.passthru or { }) // {
+      isILP64 = false;
+      implementation = "mkl";
+      blasProvider = finalAttrs.finalPackage;
+      blasImplementation = "mkl";
+      provider = finalAttrs.finalPackage;
+    };
+  }
+)
