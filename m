From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/65] python3Packages.passagemath-runtime-singular: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:49 +0000
Message-ID: <586858.patch.baebb666ad5f@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/baebb666ad5f2323b04a2a90710b98a1ae8b5608
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-runtime-singular/default.nix  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-runtime-singular/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-runtime-singular/default.nix b/pkgs/development/python-modules/passagemath/passagemath-runtime-singular/default.nix
new file mode 100644
index 000000000000..41a2a8035fd6
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-runtime-singular/default.nix
@@ -0,0 +1,31 @@
+{
+  callPackage,
+  lib,
+  singular,
+}:
+
+let
+  mkSageRuntimeConfig = callPackage ../mk-sage-runtime-config.nix { };
+in
+mkSageRuntimeConfig {
+  pname = "passagemath-runtime-singular";
+
+  sageConf = {
+    SINGULAR_BIN = lib.getExe singular;
+
+    PKG_CONFIG_PATHS = [
+      "${lib.getDev singular}/lib/pkgconfig"
+    ];
+  };
+
+  meta = {
+    description = "Runtime configuration for PassageMath with Singular";
+    longDescription = ''
+      Provides the Nix store paths for Singular through `sage.config`,
+      allowing PassageMath to discover its runtime dependencies.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
