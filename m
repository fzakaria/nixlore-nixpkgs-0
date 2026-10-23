From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] home-assistant-custom-components.spook: 5.9.0 -> 5.11.1
Date: Fri, 23 Oct 2026 20:24:35 +0000
Message-ID: <578029.patch.2933bf58108e@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/2933bf58108e0eeb4db8fd93706863faabb08d62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/spook/compare/v5.9.0...v5.11.1

Changelog: https://github.com/frenck/spook/releases/tag/v5.11.1
---
 .../custom-components/spook/package.nix       |  4 +-
 .../remove-sub-integration-symlink-hack.patch | 56 +++++--------------
 2 files changed, 16 insertions(+), 44 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
index f741fbf606c4..9a660c629864 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/spook/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "frenck";
   domain = "spook";
-  version = "5.9.0";
+  version = "5.11.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     tag = "v${version}";
-    hash = "sha256-VpA3CAvJwHPf2CMc6jGfPkh+JK2FjFCmXZ0oZa9H/I0=";
+    hash = "sha256-LO4WnmsPlvc26e4Sx/RxrZVIgEUak1oVm7Qa+SKkYUo=";
   };
 
   patches = [ ./remove-sub-integration-symlink-hack.patch ];
diff --git a/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch b/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
index 05d0ecc8e42b..36f8818352d2 100644
--- a/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
+++ b/pkgs/servers/home-assistant/custom-components/spook/remove-sub-integration-symlink-hack.patch
@@ -1,58 +1,30 @@
 diff --git a/custom_components/spook/__init__.py b/custom_components/spook/__init__.py
-index 4223fac..6891ee9 100644
+index 2b337e24..2521e2e4 100644
 --- a/custom_components/spook/__init__.py
 +++ b/custom_components/spook/__init__.py
-@@ -33,49 +33,6 @@ if TYPE_CHECKING:
+@@ -95,21 +95,6 @@ def _async_restart_for_sub_integrations(hass: HomeAssistant) -> bool:
  
  async def async_setup_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
      """Set up from a config entry."""
--    # Symlink all sub integrations from Spook to the parent integrations folder
--    # if one is missing, we have to restart Home Assistant.
+-    # Symlink all sub integrations from Spook to the parent integrations folder.
 -    # This is a workaround for the fact that Home Assistant doesn't support
--    # sub integrations.
--    if await hass.async_add_executor_job(link_sub_integrations, hass):
--        LOGGER.debug("Newly symlinked sub integrations, restarting Home Assistant")
+-    # sub integrations. The loader only scans custom_components once, so a
+-    # freshly linked one needs it to look again, no restart required.
+-    if linked := await hass.async_add_executor_job(link_sub_integrations, hass):
+-        LOGGER.debug("Newly symlinked sub integrations, rescanning custom components")
+-        async_clear_custom_components_cache(hass)
 -
--        @callback
--        def _restart(_: Event | None = None) -> None:
--            """Restart Home Assistant."""
--            hass.data["homeassistant_stop"] = asyncio.create_task(
--                hass.async_stop(RESTART_EXIT_CODE),
--            )
--
--        # User asked to restart Home Assistant in the config flow.
--        if hass.data.get(DOMAIN) == "Boo!":
--            _restart()
--            return False
--
--        # Should be OK to restart. Better to do it before anything else started.
--        if hass.state == CoreState.starting:
--            _restart()
+-        # A helper made with a sub integration before its link went missing
+-        # had nothing to set it up with when Home Assistant started, and that
+-        # is not tried again. Only a restart picks it up.
+-        waiting = _has_entries_waiting(hass, linked)
+-        if waiting and not _async_restart_for_sub_integrations(hass):
 -            return False
--
--        # If all other fails, but we are not running yet... wait for it.
--        if hass.state == CoreState.not_running:
--            # Listen to both... just in case.
--            hass.bus.async_listen_once(EVENT_HOMEASSISTANT_START, _restart)
--            hass.bus.async_listen_once(EVENT_HOMEASSISTANT_STARTED, _restart)
--            return False
--
--        LOGGER.info(
--            "Home Assistant needs to be restarted in for Spook to complete setting up",
--        )
--        ir.async_create_issue(
--            hass=hass,
--            domain=DOMAIN,
--            issue_id="restart_required",
--            is_fixable=True,
--            severity=ir.IssueSeverity.WARNING,
--            translation_key="restart_required",
--        )
 -
      # Forward async_setup_entry to ectoplasms
      await async_forward_setup_entry(hass, entry)
  
-@@ -117,4 +74,3 @@ async def async_unload_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
+@@ -213,4 +198,3 @@ async def async_unload_entry(hass: HomeAssistant, entry: ConfigEntry) -> bool:
  
  async def async_remove_entry(hass: HomeAssistant, _: ConfigEntry) -> None:
      """Remove a config entry."""
