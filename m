From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.blueprints-updater: init at 2.4.0
Date: Fri, 08 May 2026 00:35:08 +0000
Message-ID: <517869.patch.1cebc277d6f3@nixpkgs.nixlore.dev>
In-Reply-To: <517869@nixpkgs.nixlore.dev>
References: <517869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517869/commits/1cebc277d6f3416b6400a6e29d7d07b5e155506c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../allow-symlinked-blueprints.diff           | 26 ++++++++
 .../blueprints-updater/package.nix            | 64 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
 create mode 100644 pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff b/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
new file mode 100644
index 000000000000..95705df6e413
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/allow-symlinked-blueprints.diff
@@ -0,0 +1,26 @@
+diff --git a/custom_components/blueprints_updater/coordinator.py b/custom_components/blueprints_updater/coordinator.py
+index 9cbbe32..92a5ab5 100644
+--- a/custom_components/blueprints_updater/coordinator.py
++++ b/custom_components/blueprints_updater/coordinator.py
+@@ -3234,21 +3234,6 @@ def scan_blueprints(
+                         continue
+ 
+                     full_path = os.path.join(root, file)
+-                    real_full_path = os.path.realpath(full_path)
+-                    try:
+-                        if (
+-                            os.path.commonpath([real_full_path, real_blueprint_path])
+-                            != real_blueprint_path
+-                        ):
+-                            _LOGGER.warning(
+-                                "Security alert: Ignoring blueprint symlink outside root: %s",
+-                                full_path,
+-                            )
+-                            continue
+-                    except (ValueError, OSError):
+-                        _LOGGER.warning("Skipping blueprint with invalid path: %s", full_path)
+-                        continue
+-
+                     if relative_path := get_blueprint_relative_path(hass, full_path):
+                         try:
+                             with open(full_path, encoding="utf-8") as f:
diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
new file mode 100644
index 000000000000..f003f9aec3ee
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  h2,
+  home-assistant,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "luuquangvu";
+  domain = "blueprints_updater";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "blueprints-updater";
+    tag = version;
+    hash = "sha256-O5HGjnj9fz+RrCq6sgdYlU1r9qFJhmUdfYWdFrwFngw=";
+  };
+
+  patches = [
+    # Do not skip blueprints symlinked from the nix store.
+    # They cannot be updated, but users probably still want to be notified if they have an update.
+    ./allow-symlinked-blueprints.diff
+  ];
+
+  postPatch = ''
+    # avoid dependency on rather big pytest-timeout
+    substituteInPlace pyproject.toml \
+      --replace-fail '"--timeout=60"' ""
+  '';
+
+  dependencies = [
+    h2
+  ];
+
+  nativeCheckInputs = [
+    home-assistant
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # pytest-homeassistant-custom-component tries to create temporary directories inside the nix store
+    "test_async_fetch_content_forum_invalid_json_sets_fetch_error"
+    "test_full_update_lifecycle"
+    "test_restore_blueprint_service"
+    "test_update_all_service"
+  ];
+
+  meta = {
+    description = "Automatically update Home Assistant blueprints via native update entities";
+    homepage = "https://github.com/luuquangvu/blueprints-updater/";
+    changelog = "https://github.com/luuquangvu/blueprints-updater/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
