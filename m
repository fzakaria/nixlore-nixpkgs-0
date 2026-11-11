From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/65] python3Packages.passagemath-runtime-givaro: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:47 +0000
Message-ID: <586858.patch.d58adc9c3470@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/d58adc9c3470d6a03aaa404b37a7ae8ddcdf3605
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-runtime-givaro/default.nix    | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-runtime-givaro/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-runtime-givaro/default.nix b/pkgs/development/python-modules/passagemath/passagemath-runtime-givaro/default.nix
new file mode 100644
index 000000000000..51a945212a0f
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-runtime-givaro/default.nix
@@ -0,0 +1,29 @@
+{
+  callPackage,
+  givaro,
+  lib,
+}:
+
+let
+  mkSageRuntimeConfig = callPackage ../mk-sage-runtime-config.nix { };
+in
+mkSageRuntimeConfig {
+  pname = "passagemath-runtime-givaro";
+
+  sageConf = {
+    PKG_CONFIG_PATHS = [
+      "${lib.getDev givaro}/lib/pkgconfig"
+    ];
+  };
+
+  meta = {
+    description = "Runtime configuration for PassageMath with Givaro";
+    longDescription = ''
+      Provides the Nix store paths for Givaro through `sage.config`,
+      allowing PassageMath to discover its runtime dependencies.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
