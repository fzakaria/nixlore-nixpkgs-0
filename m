From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/65] python3Packages.passagemath-runtime-fflas-ffpack: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:45 +0000
Message-ID: <586858.patch.c2426ac2413b@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/c2426ac2413bde368444f9857b2f70f34bde5df8
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-runtime-fflas-ffpack/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-runtime-fflas-ffpack/default.nix b/pkgs/development/python-modules/passagemath/passagemath-runtime-fflas-ffpack/default.nix
new file mode 100644
index 000000000000..bc0f11fa6fb4
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-runtime-fflas-ffpack/default.nix
@@ -0,0 +1,29 @@
+{
+  callPackage,
+  fflas-ffpack,
+  lib,
+}:
+
+let
+  mkSageRuntimeConfig = callPackage ../mk-sage-runtime-config.nix { };
+in
+mkSageRuntimeConfig {
+  pname = "passagemath-runtime-fflas-ffpack";
+
+  sageConf = {
+    PKG_CONFIG_PATHS = [
+      "${lib.getDev fflas-ffpack}/lib/pkgconfig"
+    ];
+  };
+
+  meta = {
+    description = "Runtime configuration for PassageMath with FFLAS-FFPACK";
+    longDescription = ''
+      Provides the Nix store paths for FFLAS-FFPACK through `sage.config`,
+      allowing PassageMath to discover its runtime dependencies.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
