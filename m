From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: use librespot-ma as spotify provider
Date: Mon, 29 Sep 2025 11:22:54 +0000
Message-ID: <447147.patch.4e23b4365f17@nixpkgs.nixlore.dev>
In-Reply-To: <447147@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147/commits/4e23b4365f17ca3f1e0a44f0cacb7a731b55cf27
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/audio/music-assistant.nix        |  2 +-
 .../mu/music-assistant/librespot.patch        | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index dadab7aa906f..b38e77ce9f4e 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -85,7 +85,7 @@ in
           lsof
         ]
         ++ lib.optionals (lib.elem "spotify" cfg.providers) [
-          librespot
+          librespot-ma
         ]
         ++ lib.optionals (lib.elem "snapcast" cfg.providers) [
           snapcast
diff --git a/pkgs/by-name/mu/music-assistant/librespot.patch b/pkgs/by-name/mu/music-assistant/librespot.patch
index e69de29bb2d1..5e130993be65 100644
--- a/pkgs/by-name/mu/music-assistant/librespot.patch
+++ b/pkgs/by-name/mu/music-assistant/librespot.patch
@@ -0,0 +1,25 @@
+diff --git a/music_assistant/providers/spotify/helpers.py b/music_assistant/providers/spotify/helpers.py
+index 8b6c4e78f5f3f64c9dc6206028177c99ed0542ed..25ed6e468b393d2da74167e3c2ac4bdcd2e2699e 100644
+--- a/music_assistant/providers/spotify/helpers.py
++++ b/music_assistant/providers/spotify/helpers.py
+@@ -4,6 +4,7 @@ from __future__ import annotations
+
+ import os
+ import platform
++from shutil import which
+
+ from music_assistant.helpers.process import check_output
+
+@@ -20,12 +21,8 @@ async def get_librespot_binary() -> str:
+         except OSError:
+             return None
+
+-    base_path = os.path.join(os.path.dirname(__file__), "bin")
+-    system = platform.system().lower().replace("darwin", "macos")
+-    architecture = platform.machine().lower()
+-
+     if bridge_binary := await check_librespot(
+-        os.path.join(base_path, f"librespot-{system}-{architecture}")
++        which("librespot")
+     ):
+         return bridge_binary
