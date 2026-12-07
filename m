From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.volvo_cars: drop
Date: Mon, 07 Dec 2026 10:35:30 +0000
Message-ID: <598700.patch.608044979a65@nixpkgs.nixlore.dev>
In-Reply-To: <598700@nixpkgs.nixlore.dev>
References: <598700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598700/commits/608044979a650e34980c79d39e7651f4ca142cdc
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thomasddn/ha-volvo-cars

> This custom integration is no longer maintained because Home Assistant
> now provides an official Volvo integration (also developed by yours
> truly). This repository is retained for reference and legacy use but
> will not receive further development.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../custom-components/aliases.nix             |  1 +
 .../custom-components/volvo_cars/package.nix  | 29 -------------------
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/aliases.nix b/pkgs/servers/home-assistant/custom-components/aliases.nix
index 53e7b6d55bd5..7f8d1d143f31 100644
--- a/pkgs/servers/home-assistant/custom-components/aliases.nix
+++ b/pkgs/servers/home-assistant/custom-components/aliases.nix
@@ -3,5 +3,6 @@
 _self: {
   # keep-sorted start case=no numeric=yes block=yes
   volkswagencarnet = throw "home-assistant-custom-lovelace-modules.volkswagencarnet has been removed because it is broken. See <https://github.com/robinostlund/homeassistant-volkswagencarnet/issues/989> for more details."; # Added 2026-11-06
+  volvo_cars = throw "home-assistant-custom-components.volvo_cars has been removed because upstream archived it in favour of the official Home Assistant `volvo` integration; use `services.home-assistant.extraComponents = [ \"volvo\" ];` instead. See <https://github.com/thomasddn/ha-volvo-cars> for more details."; # Added 2026-12-07
   # keep-sorted end
 }
diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
deleted file mode 100644
index 24cca802d35b..000000000000
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "thomasddn";
-  domain = "volvo_cars";
-  version = "1.5.7";
-
-  src = fetchFromGitHub {
-    owner = "thomasddn";
-    repo = "ha-volvo-cars";
-    tag = "v${version}";
-    hash = "sha256-2wRqEa7jVumbRNCGrFa0gYEzgGwUrMnW2A8JhPTTMCc=";
-  };
-
-  meta = {
-    changelog = "https://github.com/thomasddn/ha-volvo-cars/releases/tag/${src.tag}";
-    homepage = "https://github.com/thomasddn/ha-volvo-cars";
-    description = "Volvo Cars Home Assistant integration";
-    maintainers = with lib.maintainers; [
-      matteopacini
-      seberm
-    ];
-    license = lib.licenses.gpl3Only;
-  };
-}
