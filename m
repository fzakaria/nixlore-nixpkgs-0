From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/65] Helper function: mkSageRuntimeConfig
Date: Wed, 11 Nov 2026 18:51:44 +0000
Message-ID: <586858.patch.a407d6d7d931@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/a407d6d7d9314528f12eb11441f61186a743e05b
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is used to create packages which will be used by
passagemath-conf at runtime.
---
 .../passagemath/mk-sage-runtime-config.nix    | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/mk-sage-runtime-config.nix

diff --git a/pkgs/development/python-modules/passagemath/mk-sage-runtime-config.nix b/pkgs/development/python-modules/passagemath/mk-sage-runtime-config.nix
new file mode 100644
index 000000000000..84c839646b92
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/mk-sage-runtime-config.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  lib,
+  python,
+  writeText,
+}:
+
+{
+  pname,
+  version ? "10.8.13",
+  sageConf,
+  ...
+}@args:
+
+let
+  moduleName = lib.replaceStrings [ "-" ] [ "_" ] pname;
+
+  configFile = writeText "${moduleName}.py" ''
+    import json
+
+    globals().update(
+        json.loads(${builtins.toJSON (builtins.toJSON sageConf)})
+    )
+  '';
+in
+
+buildPythonPackage (
+  removeAttrs args [ "sageConf" ]
+  // {
+    inherit pname version;
+
+    pyproject = false;
+    dontUnpack = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm644 ${configFile} \
+        "$out/${python.sitePackages}/_sage_conf/${moduleName}.py"
+
+      runHook postInstall
+    '';
+  }
+)
