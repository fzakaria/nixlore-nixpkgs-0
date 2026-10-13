From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yamlpath: init at 3.9.1
Date: Tue, 13 Oct 2026 22:36:36 +0000
Message-ID: <573811.patch.e73cfe61f201@nixpkgs.nixlore.dev>
In-Reply-To: <573811@nixpkgs.nixlore.dev>
References: <573811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573811/commits/e73cfe61f201d21bebc9621f0c43437b97b5d0ed
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also reverts commit 0a748530d4025ed263ab80c190a0e932801f954d.
---
 pkgs/by-name/ya/yamlpath/package.nix | 55 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 -
 2 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ya/yamlpath/package.nix

diff --git a/pkgs/by-name/ya/yamlpath/package.nix b/pkgs/by-name/ya/yamlpath/package.nix
new file mode 100644
index 000000000000..9c0100c48675
--- /dev/null
+++ b/pkgs/by-name/ya/yamlpath/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  hiera-eyaml,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "yamlpath";
+  version = "3.9.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wwkimball";
+    repo = "yamlpath";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g6DCm2m4521xACWZ6D/HjaWKthSxlNeUocNnUNArWRk=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    python-dateutil
+    ruamel-yaml
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    hiera-eyaml
+    mock
+    pytest-console-scripts
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export PATH=$PATH:$out/bin
+  '';
+
+  pythonImportsCheck = [
+    "yamlpath"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line processors for YAML/JSON/Compatible data";
+    homepage = "https://github.com/wwkimball/yamlpath";
+    changelog = "https://github.com/wwkimball/yamlpath/releases/tag/v${finalAttrs.version}";
+    longDescription = ''
+      Command-line get/set/merge/validate/scan/convert/diff processors for YAML/JSON/Compatible data
+      using powerful, intuitive, command-line friendly syntax
+    '';
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35866e4823a0..97dbf89f8827 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3177,7 +3177,6 @@ mapAliases {
   yacas-gui = throw "'yacas-gui' has been removed, as it depended on qt5 webengine. Upstream is considering deprecation of the gui entirely, see https://github.com/grzegorzmazur/yacas/issues/361."; # Added 2026-02-11
   yafaray-core = throw "'yafaray-core' has been renamed to/replaced by 'libyafaray'"; # Converted to throw 2025-10-27
   yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
-  yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   yarGen = warnAlias "'yarGen' has been renamed to 'yargen'" yargen; # Added 2026-02-12
   yarn2nix = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   yarn2nix-moretea = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
