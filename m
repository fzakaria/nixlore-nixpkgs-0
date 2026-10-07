From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.homeassistant-stubs: drop
Date: Wed, 07 Oct 2026 16:30:26 +0000
Message-ID: <571402.patch.49cdfe951218@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/49cdfe95121862bf621b10acdd3d09b50d93c294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived the project.
---
 pkgs/servers/home-assistant/stubs.nix | 51 ---------------------------
 pkgs/top-level/python-aliases.nix     |  1 +
 pkgs/top-level/python-packages.nix    |  2 --
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/stubs.nix

diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
deleted file mode 100644
index 444cb1d759e6..000000000000
--- a/pkgs/servers/home-assistant/stubs.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  hatch-vcs,
-  home-assistant,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "homeassistant-stubs";
-  version = "2026.9.4";
-  pyproject = true;
-
-  disabled = python.version != home-assistant.python3Packages.python.version;
-
-  src = fetchFromGitHub {
-    owner = "KapJI";
-    repo = "homeassistant-stubs";
-    tag = version;
-    hash = "sha256-EO1X4HPz6dDLjvstacr9YF0I1xrpe4MYTkOEkqm55YM=";
-  };
-
-  build-system = [
-    hatchling
-    hatch-vcs
-    home-assistant
-  ];
-
-  postPatch = ''
-    # Relax constraint to year and month
-    substituteInPlace pyproject.toml --replace-fail \
-      'homeassistant==${version}' \
-      'homeassistant~=${lib.versions.majorMinor home-assistant.version}'
-  '';
-
-  pythonImportsCheck = [
-    "homeassistant-stubs"
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Typing stubs for Home Assistant Core";
-    homepage = "https://github.com/KapJI/homeassistant-stubs";
-    changelog = "https://github.com/KapJI/homeassistant-stubs/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.home-assistant ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e1fdc81c10c0..2017277d6ec3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -321,6 +321,7 @@ mapAliases {
   holistic-trace-analysis = throw "'holistic-trace-analysis' was removed because there is no such package on PyPI"; # added 2026-02-28
   hologram = throw "'hologram' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   homeassistant-bring-api = throw "'homeassistant-bring-api' has been renamed to/replaced by 'bring-api'"; # Converted to throw 2025-10-29
+  homeassistant-stubs = throw "'homeassistant-stubs' has been archived upstream. Use the full 'home-assistant' package instead for typing information."; # added 2026-10-07"
   homepluscontrol = throw "'homepluscontrol' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   howdoi = throw "'howdoi' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23023cc21ee6..d6a7e1df162d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7769,8 +7769,6 @@ self: super: with self; {
 
   home-connect-async = callPackage ../development/python-modules/home-connect-async { };
 
-  homeassistant-stubs = callPackage ../servers/home-assistant/stubs.nix { };
-
   homeconnect = callPackage ../development/python-modules/homeconnect { };
 
   homekit-audio-proxy = callPackage ../development/python-modules/homekit-audio-proxy { };
