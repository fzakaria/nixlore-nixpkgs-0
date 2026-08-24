From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ha_mcp_tools: Install Python module via Nix instead of UV
Date: Mon, 24 Aug 2026 20:01:06 +0000
Message-ID: <556183.patch.060e6eee7f80@nixpkgs.nixlore.dev>
In-Reply-To: <556183@nixpkgs.nixlore.dev>
References: <556183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556183/commits/060e6eee7f80fd00378a93c8b5abe0d0777af76b
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha_mcp_tools/disable-update-entity.patch        | 12 ++++++++++++
 .../custom-components/ha_mcp_tools/package.nix      |  7 ++++++-
 .../ha_mcp_tools/skip-uv-install.patch              | 13 +++++++++++++
 3 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ha_mcp_tools/disable-update-entity.patch
 create mode 100644 pkgs/servers/home-assistant/custom-components/ha_mcp_tools/skip-uv-install.patch

diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/disable-update-entity.patch b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/disable-update-entity.patch
new file mode 100644
index 000000000000..706fdf32cb2f
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/disable-update-entity.patch
@@ -0,0 +1,12 @@
+--- a/custom_components/ha_mcp_tools/update.py	2026-08-13 12:08:27
++++ b/custom_components/ha_mcp_tools/update.py	2026-08-13 12:08:30
+@@ -65,8 +65,7 @@
+     hass: HomeAssistant, entry: ConfigEntry, async_add_entities: AddEntitiesCallback
+ ) -> None:
+     """Add the single server-package update entity for this config entry."""
+-    coordinator: ServerVersionCoordinator = hass.data[DOMAIN][DATA_UPDATE_COORDINATOR]
+-    async_add_entities([ServerUpdateEntity(coordinator, entry)])
++    return
+
+
+ class ServerUpdateEntity(CoordinatorEntity[ServerVersionCoordinator], UpdateEntity):
diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index 17f633b41ba7..6529c710c582 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildHomeAssistantComponent,
   ha-mcp,
   nix-update-script,
@@ -12,6 +11,7 @@ buildHomeAssistantComponent {
   inherit (ha-mcp.src) owner;
 
   dependencies = [
+    ha-mcp
     ruamel-yaml
   ];
 
@@ -22,6 +22,11 @@ buildHomeAssistantComponent {
     ];
   };
 
+  patches = [
+    ./skip-uv-install.patch
+    ./disable-update-entity.patch
+  ];
+
   meta = {
     inherit (ha-mcp.meta)
       changelog
diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/skip-uv-install.patch b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/skip-uv-install.patch
new file mode 100644
index 000000000000..8367ae40b93c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/skip-uv-install.patch
@@ -0,0 +1,13 @@
+--- a/custom_components/ha_mcp_tools/embedded_server.py	2026-08-13 12:08:27
++++ b/custom_components/ha_mcp_tools/embedded_server.py	2026-08-13 12:08:30
+@@ -695,6 +695,10 @@
+         Never imports ``ha_mcp`` in this (main) process — that happens only inside
+         the worker thread.
+         """
++        installed_version = await self._hass.async_add_executor_job(_installed_ha_mcp_version)
++        if installed_version is not None and _is_compatible_embedded_version(installed_version):
++            _LOGGER.info("HA-MCP package %s already satisfied in environment; skipping uv install", installed_version)
++            return installed_version
+         await self._async_wait_for_pending_install()
+
+         stored_spec = self._entry.data.get(DATA_LAST_PIP_SPEC)
