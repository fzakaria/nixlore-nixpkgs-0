From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-components.uix: init
Date: Fri, 23 Oct 2026 11:14:02 +0000
Message-ID: <577766.patch.2e36d22db820@nixpkgs.nixlore.dev>
In-Reply-To: <577766@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766/commits/2e36d22db820437542d4c04763152fa491fb6d43
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/uix/package.nix         | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/uix/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/uix/package.nix b/pkgs/servers/home-assistant/custom-components/uix/package.nix
new file mode 100644
index 000000000000..658bbd67ba83
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/uix/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  pytestCheckHook,
+  pyyaml,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "Lint-Free-Technology";
+  domain = "uix";
+  version = "8.4.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "uix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+JRkonJeBBY7O9rSG/HQK1+HU1lktSvUuWYWyvSv1yo=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    name = "uix-${finalAttrs.version}-npm-deps";
+    hash = "sha256-lWJiCetV3oJz9EsZ7a7pFsOXdZKKOTfHyoh5emhaHK0=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyyaml
+  ];
+
+  # needs docker and a browser
+  pytestFlags = [ "--noconftest" ];
+
+  disabledTestPaths = [
+    # need playwright and a Home Assistant container
+    "tests/test_console_debug_dom_helpers.py"
+    "tests/test_forge_spark_form_data.py"
+    "tests/test_forge_spark_map_positions.py"
+    "tests/visual"
+  ];
+
+  disabledTests = [
+    # broken upstream
+    "test_all_doc_images_are_tracked"
+  ];
+
+  # drop the prebuilt bundles checked into the repo, so the build regenerates them
+  postPatch = ''
+    rm custom_components/uix/*.js custom_components/uix/*.js.gz
+  '';
+
+  npmBuildScript = "build";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "UI eXtension for Home Assistant, the successor of card-mod";
+    homepage = "https://github.com/Lint-Free-Technology/uix";
+    changelog = "https://github.com/Lint-Free-Technology/uix/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
