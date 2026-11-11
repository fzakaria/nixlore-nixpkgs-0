From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/65] python3Packages.passagemath-runtime-linbox: init at 10.8.13
Date: Wed, 11 Nov 2026 18:51:48 +0000
Message-ID: <586858.patch.f413c162fc47@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/f413c162fc4726b2f25080516c67a2a5c78aaca6
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../passagemath-runtime-linbox/default.nix    | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-runtime-linbox/default.nix

diff --git a/pkgs/development/python-modules/passagemath/passagemath-runtime-linbox/default.nix b/pkgs/development/python-modules/passagemath/passagemath-runtime-linbox/default.nix
new file mode 100644
index 000000000000..3b933463778b
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-runtime-linbox/default.nix
@@ -0,0 +1,29 @@
+{
+  callPackage,
+  lib,
+  linbox,
+}:
+
+let
+  mkSageRuntimeConfig = callPackage ../mk-sage-runtime-config.nix { };
+in
+mkSageRuntimeConfig {
+  pname = "passagemath-runtime-linbox";
+
+  sageConf = {
+    PKG_CONFIG_PATHS = [
+      "${lib.getDev linbox}/lib/pkgconfig"
+    ];
+  };
+
+  meta = {
+    description = "Runtime configuration for PassageMath with LinBox";
+    longDescription = ''
+      Provides the Nix store paths for LinBox through `sage.config`,
+      allowing PassageMath to discover its runtime dependencies.
+    '';
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
